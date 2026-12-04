#!/usr/bin/env python3
"""Send every prompt in prompts/ to every model in the config, `runs` times. One JSON per call; every call is
also traced in Langfuse. Resumable: calls that already have an ok answer are skipped.
Output: $RP_RUN_DIR (framework run) or runs/pilot/ (pilot).  Env: firmware (langfuse 4.15.6, requests, pyyaml)."""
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

# ---- settings: experiment folder, config, filled prompts
ROOT = Path(__file__).resolve().parents[1]                              # code/sm4-md5-lookalikes/
CFG = yaml.safe_load((ROOT / "config" / "sm4_md5.yaml").read_text())   # every setting comes from here
PROMPTS = ROOT / CFG["prompts_dir"]                                     # the 40 filled prompts + manifest.csv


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
# Output folder: the framework's run folder when run through run.sh (RP_RUN_DIR), otherwise runs/pilot/
OUT = Path(os.environ["RP_RUN_DIR"]) if os.environ.get("RP_RUN_DIR") else ROOT / CFG["runs_dir"] / "pilot"
(OUT / "logs").mkdir(parents=True, exist_ok=True)

# ---- per-process tag: with --models X the log and summary files are named after X, so models running in
#      parallel (one tmux session each) never write to the same file
TAG = sys.argv[sys.argv.index("--models") + 1].replace(",", "+") if "--models" in sys.argv else "all"

# ---- logging: every message goes to logs/run_llm_<TAG>.log (appended across restarts) and to the terminal
log = logging.getLogger("run_llm")
log.setLevel(logging.INFO)
for h in (logging.FileHandler(OUT / "logs" / f"run_llm_{TAG}.log"), logging.StreamHandler()):
    h.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s"))
    log.addHandler(h)


def call_openrouter(model_id: str, prompt: str) -> dict:
    """Send one prompt to one model through OpenRouter's chat-completions API.

    Uses the config's temperature, top_p, max_output_tokens and the provider's reasoning switch
    ({"enabled": true}). The key goes in the Authorization header.

    Returns a dict with the same keys as call_aistudio:
      success: http=200, text (the answer), reasoning (reasoning text, "" if none returned), finish
               (finish_reason), served_by (OpenRouter's underlying host), tokens_in, tokens_out
      failure: http (status code), error (provider message, ≤500 chars)
    """
    p = CFG["providers"]["openrouter"]
    body = {"model": model_id, "messages": [{"role": "user", "content": prompt}],
            "temperature": CFG["temperature"], "top_p": CFG["top_p"],
            "max_tokens": CFG["max_output_tokens"], "reasoning": p["reasoning"]}
    r = requests.post(f"{p['api_base']}/chat/completions", json=body, timeout=CFG["request_timeout_s"],
                      headers={"Authorization": f"Bearer {os.environ[p['key_vars'][0]]}"})
    j = r.json() if r.content else {}                                   # empty reply -> {} instead of a crash
    if r.status_code != 200 or "choices" not in j:                      # HTTP error, or 200 without an answer
        return {"http": r.status_code, "error": str(j.get("error", r.text[:500]))}
    c, u = j["choices"][0], j.get("usage", {})
    m = c.get("message", {})
    return {"http": 200, "text": m.get("content") or "", "reasoning": m.get("reasoning") or "",
            "finish": c.get("finish_reason"), "served_by": j.get("provider"),
            "tokens_in": u.get("prompt_tokens"), "tokens_out": u.get("completion_tokens")}


def call_aistudio(model_id: str, prompt: str) -> dict:
    """Send one prompt to one model through Google AI Studio's generateContent API (Gemini / Gemma).

    Uses the config's temperature, top_p (as topP), max_output_tokens (as maxOutputTokens) and the provider's
    thinkingConfig ({"thinkingBudget": -1}: think as much as needed). The key goes in the x-goog-api-key
    header, never in the URL, so it cannot end up in a log.

    Gemini returns its thinking as response parts marked `thought: true`; those go to `reasoning`, the rest
    to `text`. Returns the same keys as call_openrouter, plus thought_tokens.
    """
    p = CFG["providers"]["aistudio"]
    gen = {"temperature": CFG["temperature"], "topP": CFG["top_p"],
           "maxOutputTokens": CFG["max_output_tokens"], "thinkingConfig": p["thinking"]}
    body = {"contents": [{"parts": [{"text": prompt}]}], "generationConfig": gen}
    r = requests.post(f"{p['api_base']}/models/{model_id}:generateContent", json=body,
                      timeout=CFG["request_timeout_s"],
                      headers={"x-goog-api-key": os.environ[p["key_vars"][0]]})
    j = r.json() if r.content else {}
    if r.status_code != 200 or not j.get("candidates"):
        return {"http": r.status_code, "error": str(j.get("error", r.text[:500]))}
    c, u = j["candidates"][0], j.get("usageMetadata", {})
    parts = c.get("content", {}).get("parts", [])
    return {"http": 200, "text": "".join(x.get("text", "") for x in parts if not x.get("thought")),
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
    """
    rpm = model.get("rpm") or CFG["default_rpm"]
    prov = CFG["providers"][model["provider"]]
    until_ok = set(prov.get("retry_until_ok", []))                     # AI Studio: retry these without limit
    res = {}
    attempt = 0
    while True:
        attempt += 1
        wait = 60.0 / rpm - (time.monotonic() - _last_call.get(model["label"], 0))
        if wait > 0:
            time.sleep(wait)                                            # respect the model's rate limit
        _last_call[model["label"]] = time.monotonic()
        try:
            res = CALL[model["provider"]](model["model_id"], prompt)
        except requests.RequestException as e:                          # network problem -> retryable
            res = {"http": None, "error": f"{type(e).__name__}: {e}"}
        res["attempts"] = attempt
        if res.get("http") == 200 or res.get("http") not in RETRY_HTTP | {None}:
            return res                                                  # success, or an error not worth retrying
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
    name = f"{row['program']}/{row['view']}/{row['layer']}"
    with langfuse.start_as_current_observation(as_type="span", name=name,
                                               input={"program": row["program"], "view": row["view"],
                                                      "layer": row["layer"], "run": run}) as root:
        with propagate_attributes(session_id=f"sm4md5-{model['label']}-run{run}", trace_name=name,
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


def run_one(model: dict, run: int, row: dict) -> str:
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
    out = OUT / "calls" / model["label"] / f"run{run}" / row["file"].replace(".txt", ".json")
    if out.is_file() and json.loads(out.read_text()).get("status") == "ok":
        return "skipped", None                                          # already answered in an earlier start
    prompt = (PROMPTS / row["file"]).read_text()
    if hashlib.sha256(prompt.encode()).hexdigest() != row["sha256"]:
        sys.exit(f"{row['file']} changed since build_prompts.py - rebuild the prompts")
    started = datetime.now(timezone.utc).isoformat()
    res, trace_id = traced_call(model, run, row, prompt)
    status = "ok" if res.get("http") == 200 and res.get("text") else "failed"   # ok needs 200 AND an answer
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
    trunc = str(res.get("finish")).lower() in ("length", "max_tokens")  # stopped at the output-token limit
    log.info(f"{status:<6} {model['label']:<22} run{run} {row['file']}  finish={res.get('finish')}"
             f"{'  TRUNCATED' if trunc else ''}  reasoning={'yes' if res.get('reasoning') else 'no'}"
             f"  tok={res.get('tokens_in')}/{res.get('tokens_out')}")
    fail = None
    if status != "ok" or trunc:
        fail = {"model": model["label"], "run": run, "prompt": row["file"], "status": "truncated" if trunc else status,
                "http": res.get("http"), "attempts": res.get("attempts"),
                "timeout": "Timeout" in str(res.get("error", "")) or res.get("http") == 408,
                "error": str(res.get("error", ""))[:300]}
    return ("truncated" if trunc else status), fail


def main() -> int:
    """Parse the options, then send every prompt to every selected model, `runs` times.

    Options: --models (comma-separated labels), --runs, --limit (first N prompts only), --dry-run (print the
    number of calls and stop). Order: model → run → prompt, so one model finishes before the next starts.
    In all cases (finish, error or Ctrl-C) the `finally` block flushes queued Langfuse traces and writes
    metrics/summary_<TAG>.json: per-model counts of ok / failed / truncated / skipped, and a `failures` list
    (every call that failed, timed out or was truncated, with its error). Runs per model: --runs, else the
    model's own `runs` in the config, else the config's `runs`.
    """
    ap = argparse.ArgumentParser()
    ap.add_argument("--models", help="comma-separated labels (default: all in the config)")
    ap.add_argument("--runs", type=int, help="runs per model (default: the model's `runs`, else the config's)")
    ap.add_argument("--limit", type=int, help="only the first N prompts (for a test)")
    ap.add_argument("--dry-run", action="store_true", help="count the calls, send nothing")
    a = ap.parse_args()

    rows = list(csv.DictReader(open(PROMPTS / "manifest.csv")))[: a.limit]          # the prompts, in manifest order
    models = [m for m in CFG["models"] if not a.models or m["label"] in a.models.split(",")]
    runs_of = {m["label"]: a.runs or m.get("runs") or CFG["runs"] for m in models}
    total = sum(runs_of.values()) * len(rows)
    log.info(f"output {OUT} | {len(models)} models, runs {sorted(set(runs_of.values()))} x {len(rows)} prompts "
             f"= {total} calls")
    if a.dry_run:
        return 0

    counts: dict = {}
    failures: list = []
    try:
        for model in models:
            for run in range(1, runs_of[model["label"]] + 1):
                for row in rows:
                    st, fail = run_one(model, run, row)
                    counts.setdefault(model["label"], {}).setdefault(st, 0)
                    counts[model["label"]][st] += 1
                    if fail:
                        failures.append(fail)
    finally:
        langfuse.flush()                                                # send traces still in the queue
        (OUT / "metrics").mkdir(exist_ok=True)
        (OUT / "metrics" / f"summary_{TAG}.json").write_text(
            json.dumps({"counts": counts, "failures": failures}, indent=2))
        log.info(f"summary: {json.dumps(counts)} | {len(failures)} failed/truncated calls "
                 f"({sum(f['timeout'] for f in failures)} timeouts) -> metrics/summary_{TAG}.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())
