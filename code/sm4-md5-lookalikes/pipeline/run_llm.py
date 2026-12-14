#!/usr/bin/env python3
"""Send every prompt in prompts/ to every model in the config, `runs` times. One JSON per call; every call is
also traced in Langfuse. Resumable: calls that already have an ok answer are skipped.
Output: the framework run folder (RP_RUN_DIR, via RunContext) or runs/pilot/ (pilot).  Env: firmware (langfuse 4.15.6, requests, pyyaml)."""
import argparse
import csv
import hashlib
import json
import logging
import os
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

import requests
import yaml

# ---- settings. Framework run (run.sh sets RP_RUN_DIR): config = the run's snapshot, outputs in the run folder's
#      artifacts/, logs/, metrics/ (via RunContext). Pilot (no RP_RUN_DIR): config file, outputs in runs/pilot/.
ROOT = Path(__file__).resolve().parents[1]                              # code/sm4-md5-lookalikes/
sys.path.insert(0, str(Path(__file__).resolve().parent))
CTX = None
if os.environ.get("RP_RUN_DIR"):
    from run_context import RunContext
    CTX = RunContext.from_env()
CFG = CTX.config() if CTX else yaml.safe_load((ROOT / "config" / "sm4_md5.yaml").read_text())
PROMPTS = ROOT / CFG["prompts_dir"]                                     # the filled prompts (8 per program) + manifest.csv


def load_env(path: Path) -> None:
    """Load KEY=value lines from the experiment's .env file into this process's environment.

    Skips blank lines and # comments, accepts an optional leading `export `, strips surrounding quotes.
    Values are never printed. A variable already set in the shell is kept (setdefault), so the shell wins.
    """
    for line in path.read_text().splitlines():
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            k, v = line.removeprefix("export ").split("=", 1)
            os.environ.setdefault(k.strip(), v.strip().strip('"').strip("'"))


load_env(ROOT / CFG["env_file"])                                        # API keys + LANGFUSE_* (never printed)
OUT = CTX.run_dir if CTX else ROOT / CFG["runs_dir"] / "pilot"
CALLS = (CTX.path("artifacts") if CTX else OUT) / "calls"               # one JSON per call
LOGS = CTX.path("logs") if CTX else OUT / "logs"
METRICS = CTX.path("metrics") if CTX else OUT / "metrics"
log = logging.getLogger("run_llm")


def setup_logging(tag: str) -> None:
    """Send log messages to LOGS/run_llm_<tag>.log (appended across restarts) and to the terminal.

    <tag> is the --models value (or "all"), so models running in parallel never share a log file.
    """
    LOGS.mkdir(parents=True, exist_ok=True)
    log.setLevel(logging.INFO)
    for h in (logging.FileHandler(LOGS / f"run_llm_{tag}.log"), logging.StreamHandler()):
        h.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s"))
        log.addHandler(h)


_key_idx = {"openrouter": 0, "aistudio": 0}                             # which key each provider uses now


def api_key(provider: str) -> tuple[str, str]:
    """Return (variable name, key) of the provider's current key; the name is safe to log, the key is not.

    key_vars in the config lists one or more .env variables; _key_idx picks the current one. rotate_key()
    moves to the next, wrapping around after the last.
    """
    names = CFG["providers"][provider]["key_vars"]
    name = names[_key_idx[provider] % len(names)]
    return name, os.environ[name]


def rotate_key(provider: str) -> str:
    """Switch the provider to its next key (wraps around); return the new variable name for the log."""
    _key_idx[provider] += 1
    return api_key(provider)[0]


def call_openrouter(model_id: str, prompt: str, routing: dict | None = None, system: str | None = None) -> dict:
    """Send one prompt to one model through OpenRouter's chat-completions API.

    Uses the config's temperature, top_p, max_output_tokens and the provider's reasoning switch
    ({"enabled": true}). The key goes in the Authorization header.
    routing: the model's optional config `routing`, sent as OpenRouter's `provider` preferences
    (e.g. {"ignore": ["Relace"]} = never route this model to Relace).
    system: the model's optional config `system_prompt`, sent as a system message before the prompt;
    without it no system message is sent (as in every run before 2026-12-14).

    Returns a dict with the same keys as call_aistudio:
      success: http=200, text (the answer), reasoning (reasoning text, "" if none returned), finish
               (finish_reason), served_by (OpenRouter's underlying host), tokens_in, tokens_out
      failure: http (status code), error (provider message, ≤500 chars)
    """
    p = CFG["providers"]["openrouter"]
    msgs = [{"role": "user", "content": prompt}]
    if system:
        msgs.insert(0, {"role": "system", "content": system})
    body = {"model": model_id, "messages": msgs,
            "temperature": CFG["temperature"], "top_p": CFG["top_p"],
            "max_tokens": CFG["max_output_tokens"], "reasoning": p["reasoning"]}
    if routing:
        body["provider"] = routing
    r = requests.post(f"{p['api_base']}/chat/completions", json=body, timeout=CFG["request_timeout_s"],
                      headers={"Authorization": f"Bearer {api_key('openrouter')[1]}"})
    j = r.json() if r.content else {}                                   # empty reply -> {} instead of a crash
    if r.status_code != 200 or "choices" not in j:                      # HTTP error, or 200 without an answer
        return {"http": r.status_code, "error": str(j.get("error", r.text[:500]))}
    c, u = j["choices"][0], j.get("usage", {})
    m = c.get("message", {})
    return {"http": 200, "text": m.get("content") or "", "reasoning": m.get("reasoning") or "",
            "finish": c.get("finish_reason"), "served_by": j.get("provider"),
            "tokens_in": u.get("prompt_tokens"), "tokens_out": u.get("completion_tokens")}


def call_aistudio(model_id: str, prompt: str, routing: dict | None = None, system: str | None = None) -> dict:
    """Send one prompt to one model through Google AI Studio's generateContent API (Gemini / Gemma).

    Uses the config's temperature, top_p (as topP), max_output_tokens (as maxOutputTokens) and the provider's
    thinkingConfig ({"thinkingBudget": -1}: think as much as needed). The key goes in the x-goog-api-key
    header, never in the URL, so it cannot end up in a log.

    Gemini returns its thinking as response parts marked `thought: true`; those go to `reasoning`, the rest
    to `text`. Returns the same keys as call_openrouter, plus thought_tokens.
    """
    if system:
        raise ValueError("system_prompt is only supported for OpenRouter models")
    p = CFG["providers"]["aistudio"]
    gen = {"temperature": CFG["temperature"], "topP": CFG["top_p"],
           "maxOutputTokens": CFG["max_output_tokens"], "thinkingConfig": p["thinking"]}
    body = {"contents": [{"parts": [{"text": prompt}]}], "generationConfig": gen}
    r = requests.post(f"{p['api_base']}/models/{model_id}:generateContent", json=body,
                      timeout=CFG["request_timeout_s"],
                      headers={"x-goog-api-key": api_key("aistudio")[1]})
    j = r.json() if r.content else {}
    if r.status_code != 200 or not j.get("candidates"):
        return {"http": r.status_code, "error": str(j.get("error", r.text[:500]))}
    c, u = j["candidates"][0], j.get("usageMetadata", {})
    parts = c.get("content", {}).get("parts", [])
    return {"http": 200, "key_var": api_key("aistudio")[0],
            "text": "".join(x.get("text", "") for x in parts if not x.get("thought")),
            "reasoning": "".join(x.get("text", "") for x in parts if x.get("thought")),
            "thought_tokens": u.get("thoughtsTokenCount"), "finish": c.get("finishReason"),
            "tokens_in": u.get("promptTokenCount"), "tokens_out": u.get("candidatesTokenCount")}


CALL = {"openrouter": call_openrouter, "aistudio": call_aistudio}       # model's `provider` -> call function

RETRY_HTTP = {408, 429, 500, 502, 503, 504}                             # timeout, rate limit, server errors
_last_call: dict = {}                                                   # model label -> time of its last call


def call_with_retry(model: dict, prompt: str) -> dict:
    """Call one model with pacing and retries; return the provider result plus `attempts`.

    Pacing: at most `rpm` calls per minute per model (config rpm, or default_rpm when null) — sleeps only for
    the part of the 60/rpm gap that has not already passed since that model's last call.
    Retries: on timeouts (408), rate limits (429), server errors (5xx) and network errors (http=None), waits
    wait_s × attempt (30 s, 60 s, 90 s …) and tries again, up to retry.max_attempts. For a provider with
    `retry_until_ok` (AI Studio), those HTTP codes are retried WITHOUT a limit (wait capped at max_wait_s), so a
    call to an overloaded Gemma/Gemini model waits until it goes through. Any other error (e.g. 400 bad
    request, 401 wrong key) is returned at once — retrying would not help.
    On HTTP 429 with several keys (AI Studio: GEMINI_API_KEY_1..3), switches to the next key and retries at
    once; only when every key has returned 429 in a row does it wait. Key NAMES are logged, never the keys.
    """
    rpm = model.get("rpm") or CFG["default_rpm"]
    prov = CFG["providers"][model["provider"]]
    until_ok = set(prov.get("retry_until_ok", []))                     # AI Studio: retry these without limit
    n_keys = len(prov["key_vars"])
    rotations = 0                                                      # key switches since the last wait
    res = {}
    attempt = 0
    while True:
        attempt += 1
        wait = 60.0 / rpm - (time.monotonic() - _last_call.get(model["label"], 0))
        if wait > 0:
            time.sleep(wait)                                            # respect the model's rate limit
        _last_call[model["label"]] = time.monotonic()
        try:
            res = CALL[model["provider"]](model["model_id"], prompt, model.get("routing"),
                                          model.get("system_prompt"))
        except requests.RequestException as e:                          # network problem -> retryable
            res = {"http": None, "error": f"{type(e).__name__}: {e}"}
        res["attempts"] = attempt
        if res.get("http") == 200 or res.get("http") not in RETRY_HTTP | {None}:
            return res                                                  # success, or an error not worth retrying
        if res.get("http") == 429 and n_keys > 1 and rotations < n_keys - 1:
            rotations += 1
            log.warning(f"{model['label']}: 429 on this key, switching to {rotate_key(model['provider'])}")
            continue                                                    # retry at once with the next key
        rotations = 0                                                   # every key tried: wait before the next round
        endless = res.get("http") in until_ok
        if not endless and attempt >= CFG["retry"]["max_attempts"]:
            return res                                                  # out of attempts: recorded as failed
        delay = CFG["retry"]["wait_s"] * attempt
        if endless:
            delay = min(delay, prov.get("max_wait_s", 300))             # keep trying, at most max_wait_s apart
        log.warning(f"{model['label']}: attempt {attempt} failed ({res.get('http')}: {res.get('error','')[:120]}); "
                    f"retry in {delay}s")
        time.sleep(delay)


# ---- Langfuse client: reads LANGFUSE_PUBLIC_KEY / LANGFUSE_SECRET_KEY / LANGFUSE_BASE_URL from the environment
from langfuse import get_client, propagate_attributes

langfuse = get_client()


def traced_call(model: dict, run: int, row: dict, prompt: str) -> tuple[dict, str]:
    """Make one model call inside a Langfuse trace; return (result, trace id).

    Trace layout: a span named <program>/<view>/<layer> holding one generation (the model call).
    Session = model × run (sm4md5-<model>-run<k>), so the UI groups each model's run together; metadata
    carries model, provider, program, view, layer, run and the prompt's sha256.
    On success the generation gets the answer, token usage, sampling settings, finish reason, attempts and
    whether reasoning came back; on failure it is marked level=ERROR with the error message.
    The trace id is returned so each saved JSON can point to its trace.
    """
    name = CFG["langfuse"]["trace_name_format"].format(**row)
    with langfuse.start_as_current_observation(as_type="span", name=name,
                                               input={"program": row["program"], "view": row["view"],
                                                      "layer": row["layer"], "run": run}) as root:
        with propagate_attributes(session_id=CFG["langfuse"]["session_format"].format(model=model["label"], run=run), trace_name=name,
                                  metadata={"model": model["label"], "provider": model["provider"],
                                            "program": row["program"], "view": row["view"],
                                            "layer": row["layer"], "run": str(run),
                                            "prompt_sha256": row["sha256"]}):
            with langfuse.start_as_current_observation(as_type="generation", name="llm-call",
                                                       model=model["model_id"], input=prompt) as gen:
                res = call_with_retry(model, prompt)                    # the actual API call (with retries)
                if res.get("http") == 200:
                    gen.update(output=res["text"],
                               usage_details={"input": res.get("tokens_in") or 0,
                                              "output": res.get("tokens_out") or 0},
                               model_parameters={"temperature": CFG["temperature"], "top_p": CFG["top_p"],
                                                 "max_output_tokens": CFG["max_output_tokens"]},
                               metadata={"finish": res.get("finish"), "attempts": res["attempts"],
                                         "reasoning_returned": bool(res.get("reasoning"))})
                else:
                    gen.update(level="ERROR", status_message=str(res.get("error"))[:500])
        root.update(output={"finish": res.get("finish"), "http": res.get("http")})
        return res, root.trace_id


def write_progress(tag: str, expected: int, counts: dict, failures: list, started: str, final: bool = False) -> None:
    """Write METRICS/progress_<tag>.json after every call — what someone monitoring the run needs at a glance.

    Fields: models, state ("running" / "finished" — "running" with an old updated_utc means the process stopped),
    expected and done calls, percent, ok / failed / truncated / skipped, timeouts, number of failed or truncated
    calls, start time and time of this update. Written to .tmp and renamed, so a reader never sees half a file.
    """
    tot = {k: sum(c.get(k, 0) for c in counts.values()) for k in ("ok", "failed", "truncated", "skipped")}
    done = sum(tot.values())
    rec = {"models": tag, "state": "finished" if final else "running", "expected_calls": expected,
           "done_calls": done, "percent": round(100 * done / expected, 1) if expected else 0.0, **tot,
           "timeouts": sum(f["timeout"] for f in failures), "failed_or_truncated": len(failures),
           "started_utc": started, "updated_utc": datetime.now(timezone.utc).isoformat()}
    METRICS.mkdir(parents=True, exist_ok=True)
    tmp = METRICS / f"progress_{tag}.json.tmp"
    tmp.write_text(json.dumps(rec, indent=2))
    tmp.replace(METRICS / f"progress_{tag}.json")


def run_one(model: dict, run: int, row: dict) -> tuple[str, dict | None]:
    """Run one (model, run, prompt) call and save it as calls/<model>/run<k>/<prompt name>.json.

    - Skips the call if that JSON already exists with status "ok" (resume without paying twice).
    - Stops the whole script if the prompt file no longer matches the sha256 in prompts/manifest.csv
      (the prompt was edited after build_prompts.py ran).
    - Saves the RAW answer and everything about the call: model, prompt file + hash, settings, start/end time,
      Langfuse trace id, provider result (text, reasoning, finish, tokens, attempts, served_by …). Scoring is a
      later, separate step.
    - Writes to .json.tmp and renames, so a crash never leaves a half-written file marked ok.
    Returns (status, failure): status is "ok", "failed", "truncated" (hit max_output_tokens) or "skipped";
    failure is None, or a dict (model, run, prompt, status, http, attempts, timeout, error) for the run summary.
    """
    out = CALLS / model["label"] / f"run{run}" / row["file"].replace(".txt", ".json")
    if out.is_file() and json.loads(out.read_text()).get("status") == "ok":
        return "skipped", None                                          # already answered in an earlier start
    prompt = (PROMPTS / row["file"]).read_text()
    if hashlib.sha256(prompt.encode()).hexdigest() != row["sha256"]:
        sys.exit(f"{row['file']} changed since build_prompts.py - rebuild the prompts")
    started = datetime.now(timezone.utc).isoformat()
    res, trace_id = traced_call(model, run, row, prompt)
    trunc = str(res.get("finish")).lower() in ("length", "max_tokens")  # stopped at the output-token limit
    status = "ok" if res.get("http") == 200 and res.get("text") else "failed"   # ok needs 200 AND an answer
    if status == "ok" and trunc:
        status = "truncated"                                            # not "ok": resume re-sends it
    record = {"status": status, "model": model["label"], "model_id": model["model_id"],
              "provider": model["provider"], "run": run, "program": row["program"], "view": row["view"],
              "layer": row["layer"], "prompt_file": row["file"], "prompt_sha256": row["sha256"],
              "settings": {k: CFG[k] for k in ("temperature", "top_p", "max_output_tokens")},
              "started_utc": started, "finished_utc": datetime.now(timezone.utc).isoformat(),
              "langfuse_trace_id": trace_id, **res}
    out.parent.mkdir(parents=True, exist_ok=True)
    tmp = out.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(record, indent=2, ensure_ascii=False))
    tmp.replace(out)                                                    # all-or-nothing write
    log.info(f"{status:<6} {model['label']:<22} run{run} {row['file']}  finish={res.get('finish')}"
             f"{'  TRUNCATED' if trunc else ''}  reasoning={'yes' if res.get('reasoning') else 'no'}"
             f"  tok={res.get('tokens_in')}/{res.get('tokens_out')}")
    fail = None
    if status != "ok":
        fail = {"model": model["label"], "run": run, "prompt": row["file"], "status": status,
                "http": res.get("http"), "attempts": res.get("attempts"),
                "timeout": "Timeout" in str(res.get("error", "")) or res.get("http") == 408,
                "error": str(res.get("error", ""))[:300]}
    return status, fail


def select_rows(rows: list, programs: str | None, limit: int | None) -> list:
    """The manifest rows to send, in manifest order: only the comma-separated `programs` (all if None),
    then the first `limit` of those (all if None)."""
    keep = set(programs.split(",")) if programs else None
    return [r for r in rows if keep is None or r["program"] in keep][:limit]


def main() -> int:
    """Parse the options, then send every prompt to every selected model, `runs` times.

    Options: --models (comma-separated labels), --programs (comma-separated program names), --runs, --limit (first N prompts only), --dry-run (print the
    number of calls and stop). Order: model → run → prompt, so one model finishes before the next starts.
    In all cases (finish, error or Ctrl-C) the `finally` block flushes queued Langfuse traces and writes
    metrics/summary_<TAG>.json: per-model counts of ok / failed / truncated / skipped, and a `failures` list
    (every call that failed, timed out or was truncated, with its error). Runs per model: --runs, else the
    model's own `runs` in the config, else the config's `runs`.
    """
    ap = argparse.ArgumentParser()
    ap.add_argument("--models", help="comma-separated labels (default: all in the config)")
    ap.add_argument("--runs", type=int, help="runs per model (default: the model's `runs`, else the config's)")
    ap.add_argument("--programs", help="comma-separated program names, e.g. MD5_real_O3 (default: all in the manifest)")
    ap.add_argument("--limit", type=int, help="only the first N prompts (for a test)")
    ap.add_argument("--dry-run", action="store_true", help="count the calls, send nothing")
    a = ap.parse_args()
    tag = a.models.replace(",", "+") if a.models else "all"
    setup_logging(tag)

    rows = select_rows(list(csv.DictReader(open(PROMPTS / "manifest.csv"))), a.programs, a.limit)
    models = [m for m in CFG["models"] if not a.models or m["label"] in a.models.split(",")]
    runs_of = {m["label"]: a.runs or m.get("runs") or CFG["runs"] for m in models}
    total = sum(runs_of.values()) * len(rows)
    log.info(f"output {OUT} | {len(models)} models, runs {sorted(set(runs_of.values()))} x {len(rows)} prompts "
             f"= {total} calls")
    if a.dry_run:
        return 0

    counts: dict = {}
    failures: list = []
    started = datetime.now(timezone.utc).isoformat()
    write_progress(tag, total, counts, failures, started)
    try:
        for model in models:
            for run in range(1, runs_of[model["label"]] + 1):
                for row in rows:
                    st, fail = run_one(model, run, row)
                    counts.setdefault(model["label"], {}).setdefault(st, 0)
                    counts[model["label"]][st] += 1
                    if fail:
                        failures.append(fail)
                    write_progress(tag, total, counts, failures, started)   # live progress after every call
    finally:
        langfuse.flush()                                                # send traces still in the queue
        write_progress(tag, total, counts, failures, started, final=True)
        METRICS.mkdir(parents=True, exist_ok=True)
        (METRICS / f"summary_{tag}.json").write_text(
            json.dumps({"counts": counts, "failures": failures}, indent=2))
        tot = {k: sum(c.get(k, 0) for c in counts.values()) for k in ("ok", "failed", "truncated", "skipped")}
        tot["timeouts"] = sum(f["timeout"] for f in failures)
        if CTX:
            CTX.save_final_metrics(**tot)                               # one row in the experiment ledger
        log.info(f"summary: {json.dumps(counts)} | {len(failures)} failed/truncated calls "
                 f"({tot['timeouts']} timeouts) -> {METRICS / f'summary_{tag}.json'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
