"""Run the AES look-alike programs on Gemini (AI Studio API) and save scores in the sandbox's result layout.

Prompts: built exactly like the Claude 5.5 sandbox runs (sandbox templates prompts_aes/ir_<layer>_wholefile.txt,
{ENTRY_POINT} -> main, {PROGRAM} -> the whole .ll file). Parsing: the sandbox's own parse_layer().
Settings: code/aes-matmul-lookalikes/config/aes_gemini.yaml. The API key is read from GEMINI_API_KEY (environment, or the env_file
in the config) and is never printed or written to disk.

Run from the project root (the researcher runs this):
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/runs/aes_gemini_run.py            # all models in the config
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/runs/aes_gemini_run.py --list     # show which Gemini models the key can use
Re-running resumes: requests already answered are skipped, so a model stopped by its daily cap continues the next day.
"""

from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[3]
# AES_GEMINI_CONFIG picks another config (e.g. code/aes-matmul-lookalikes/config/aes_gemini_fixed.yaml); default: the original runs
CFG = yaml.safe_load((ROOT / os.environ.get("AES_GEMINI_CONFIG", "code/aes-matmul-lookalikes/config/aes_gemini.yaml")).read_text())
SANDBOX = Path(CFG["sandbox"])
OUT = ROOT / CFG["output_dir"]


class DailyCap(Exception):
    """The model's daily quota is used up; stop it and resume later."""


class MidStreamError(Exception):
    """An error sent inside the stream after it started; retried like a 5xx returned up front."""
    def __init__(self, code, message):
        super().__init__(f"HTTP {code} mid-stream: {message}")
        self.code = code


class ModelStopped(Exception):
    """A request failed or stalled; stop this model (no automatic resend) and move on."""


# ---------------------------------------------------------------- setup
def api_key(var="GEMINI_API_KEY"):
    key = os.environ.get(var)
    if not key:
        env = ROOT / CFG["env_file"]
        if env.exists():
            for line in env.read_text().splitlines():
                line = line.strip()
                if line.startswith("export "):
                    line = line[len("export "):]
                if line.startswith(f"{var}="):
                    key = line.split("=", 1)[1].strip().strip('"').strip("'")
    if not key:
        sys.exit(f"{var} not found: set it in the environment or in {CFG['env_file']}")
    return key


def load_parser():
    spec = importlib.util.spec_from_file_location("sandbox_scores", SANDBOX / CFG["parser"])
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.parse_layer


KIND_EXT = {"ir": "ll", "asm": "s"}


def entry_point(kind, form, program):
    """Same rule as the sandbox's stage1_prepare_aes.py: main keeps its name in IR and in the unstripped
    listing; in the stripped listing it is FUN_<address>, taken from the unstripped listing of the same binary."""
    if kind == "ir" or form == "unstripped":
        return CFG["entry_point"]
    unstripped = (SANDBOX / CFG["inputs"] / kind / "unstripped" / f"{program}.{KIND_EXT[kind]}").read_text()
    m = re.search(r"^main:\n\s+([0-9a-f]{8})\s", unstripped, re.M)
    if not m:
        sys.exit(f"main not found in the unstripped listing of {program}")
    return f"FUN_{m.group(1)}"


def build_prompt(variant, program, layer):
    form, kind = variant.split("-")                                  # "stripped-asm" -> ("stripped", "asm")
    template = (SANDBOX / CFG["templates"] / f"{kind}_{layer}_wholefile.txt").read_text()
    code = (SANDBOX / CFG["inputs"] / kind / form / f"{program}.{KIND_EXT[kind]}").read_text()
    return template.replace("{ENTRY_POINT}", entry_point(kind, form, program)).replace("{PROGRAM}", code)


# ---------------------------------------------------------------- API
def request(method, path, key, body=None, timeout=60):
    req = urllib.request.Request(f"{CFG['api_base']}/{path}", method=method,
                                 data=json.dumps(body).encode() if body is not None else None,
                                 headers={"x-goog-api-key": key, "Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read())


def list_models(key):
    out, token = [], None
    while True:
        page = request("GET", "models?pageSize=1000" + (f"&pageToken={token}" if token else ""), key)
        out += page.get("models", [])
        token = page.get("nextPageToken")
        if not token:
            return out


def resolve(models, key):
    """display name -> model id (e.g. 'models/gemini-...'), from the API's own list."""
    available = {m.get("displayName"): m["name"] for m in list_models(key)
                 if "generateContent" in m.get("supportedGenerationMethods", [])}
    resolved = {}
    for m in models:
        if m["display_name"] not in available:
            sys.exit(f"'{m['display_name']}' is not in this key's model list; run with --list to see the names")
        resolved[m["label"]] = available[m["display_name"]]
    return resolved


def retry_delay_s(err_body):
    for d in err_body.get("error", {}).get("details", []):
        if d.get("@type", "").endswith("RetryInfo") and "retryDelay" in d:
            return float(str(d["retryDelay"]).rstrip("s") or 0)
    return None


def stream(model_id, body, key, partial):
    """One streamed request (server-sent events). Every chunk is appended to `partial` as it arrives, so
    nothing received is lost. Returns the merged response. A silence longer than stall_timeout_s raises
    TimeoutError (the request may already be charged, so the caller does not retry it)."""
    req = urllib.request.Request(f"{CFG['api_base']}/{model_id}:streamGenerateContent?alt=sse", method="POST",
                                 data=json.dumps(body).encode(),
                                 headers={"x-goog-api-key": key, "Content-Type": "application/json"})
    parts, last = [], {}
    partial.parent.mkdir(parents=True, exist_ok=True)
    with urllib.request.urlopen(req, timeout=CFG["stall_timeout_s"]) as r, open(partial, "a") as log:
        for raw in r:                                   # each read waits at most stall_timeout_s
            line = raw.decode().strip()
            if not line.startswith("data:"):
                continue
            log.write(line[5:].strip() + "\n")
            log.flush()
            chunk = json.loads(line[5:])
            if "error" in chunk:                        # the server gave up part-way (e.g. 503 overloaded)
                raise MidStreamError(chunk["error"].get("code", 0), chunk["error"].get("message", ""))
            last = chunk
            for c in chunk.get("candidates", [])[:1]:
                parts += c.get("content", {}).get("parts", [])
    merged = dict(last)
    cand = dict((last.get("candidates") or [{}])[0])
    cand["content"] = {"role": "model", "parts": parts}
    merged["candidates"] = [cand]
    return merged


def generate(model_id, prompt, key, partial):
    """One request. Retries only errors returned before any answer was produced (429 per-minute limit, 5xx).
    AI Studio counts each of these attempts against the daily quota, so 5xx retries wait minutes, not seconds,
    and every failed attempt is printed. Returns (answer text, full response, attempts)."""
    body = {"contents": [{"role": "user", "parts": [{"text": prompt}]}],
            # thought summaries keep the stream active while the model thinks; the answer text excludes them
            "generationConfig": {"thinkingConfig": {"includeThoughts": True}}}
    for attempt in range(1, CFG["retry"]["max_attempts"] + 1):
        try:
            resp = stream(model_id, body, key, partial)
            parts = resp["candidates"][0]["content"]["parts"]
            text = "".join(p.get("text", "") for p in parts if not p.get("thought"))
            return text, resp, attempt
        except MidStreamError as e:
            print(f"    attempt {attempt}: {str(e)[:160]}", flush=True)
            time.sleep(CFG["retry"]["server_error_wait_s"] * attempt)
        except urllib.error.HTTPError as e:
            try:
                err = json.loads(e.read())
            except ValueError:
                err = {}
            msg = err.get("error", {}).get("message", "")[:160]
            print(f"    attempt {attempt}: HTTP {e.code} {msg}", flush=True)
            if e.code == 429:
                wait = retry_delay_s(err)
                quota_ids = json.dumps(err).lower()
                if "perday" in quota_ids or (wait or 0) > CFG["retry"]["long_wait_s"]:
                    raise DailyCap(err.get("error", {}).get("message", "daily quota reached"))
                time.sleep((wait or 30) + 2)
            elif e.code >= 500:                         # usually "model overloaded": give it time to clear
                time.sleep(CFG["retry"]["server_error_wait_s"] * attempt)
            else:
                raise RuntimeError(f"HTTP {e.code}: {err.get('error', {}).get('message', '')}")
        except (urllib.error.URLError, TimeoutError, OSError) as e:
            # the request reached the server and may be charged: never resend it automatically
            raise RuntimeError(f"connection lost or stalled ({e}); partial stream kept in {partial.name}")
    raise RuntimeError("no answer after retries")


# ---------------------------------------------------------------- run
RUN = CFG["run_num"]   # set per run in main(); run 1 keeps the original folder layout


def call_path(label, variant, program, layer):
    run_dir = OUT / "calls" / label if RUN == 1 else OUT / "calls" / label / f"r{RUN}"
    return run_dir / variant / f"{program}.{layer}.json"


def run_model(m, model_id, key, parse_layer, key_var=None):
    gap = 60.0 / m["rpm"] + 1.0
    for variant in CFG["variants"]:
        for program in CFG["programs"]:
            for layer in CFG["layers"]:
                path = call_path(m["label"], variant, program, layer)
                if path.exists() and json.loads(path.read_text()).get("status") == "ok":
                    continue
                prompt = build_prompt(variant, program, layer)
                t0 = time.time()
                try:
                    answer, resp, attempts = generate(model_id, prompt, key, path.with_suffix(".stream.jsonl"))
                except RuntimeError as e:          # stop this model: a failing model would spend calls on failures
                    print(f"  {m['label']:22} {variant:14} {program:11} {layer:9} FAILED: {e}")
                    raise ModelStopped(str(e))
                path.parent.mkdir(parents=True, exist_ok=True)
                # the full API response is saved first, so an answer is never lost to a later error
                path.with_suffix(".response.json").write_text(json.dumps(resp, indent=2))
                parsed = parse_layer(layer, answer)
                path.write_text(json.dumps({
                    "model_label": m["label"], "model_id": model_id, "variant": variant, "program": program,
                    "layer": layer, "status": "ok" if answer.strip() else "empty", "prompt_sha256": hashlib.sha256(prompt.encode()).hexdigest(),
                    "prompt_chars": len(prompt), "answer": answer, "parsed": parsed,
                    "usage": resp.get("usageMetadata"), "model_version": resp.get("modelVersion"),
                    "attempts": attempts, "wall_s": round(time.time() - t0, 1), "key_var": key_var,
                    "finished_at": datetime.now(timezone.utc).isoformat(timespec="seconds"),
                }, indent=2))
                print(f"  {m['label']:22} {variant:14} {program:11} {layer:9} score={parsed['score']}"
                      + ("" if answer.strip() else "  EMPTY ANSWER (will be re-requested on the next run)"))
                time.sleep(gap)


def write_results(m, model_id):
    """results_aes/<variant>/<label>/<label>_r1.json in the sandbox layout (only fields the plots use + raw)."""
    for variant in CFG["variants"]:
        rows, incomplete = [], []
        for program in CFG["programs"]:
            row = {"filename": program, "main_type": "Block Cipher" if program == "AES_real" else "AES look-alike"}
            for layer in CFG["layers"]:
                p = call_path(m["label"], variant, program, layer)
                rec = json.loads(p.read_text()) if p.exists() else None
                parsed = rec["parsed"] if rec else {"score": None, "level": None, "text": None}
                row[f"{layer}_score"] = parsed["score"]
                row["key_dependence" if layer == "confusion" else "diffusion_level"] = parsed["level"]
                row["confusion_justification" if layer == "confusion" else "diffusion_summary"] = parsed["text"]
                row[f"{layer}_raw_output"] = rec["answer"] if rec else None
                row[f"{layer}_status"] = "done" if rec else "pending"
                row[f"{layer}_prompt_sha256"] = rec["prompt_sha256"] if rec else None
            if row["confusion_score"] is None or row["diffusion_score"] is None:
                incomplete.append(program)
            rows.append(row)
        out = OUT / "results_aes" / variant / m["label"] / f"{m['label']}_r{RUN}.json"
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(json.dumps({
            "model_label": m["label"], "model_key": model_id.split("/")[-1], "model_id": model_id,
            "variant": variant, "run_num": RUN, "num_algos": len(rows), "incomplete_algos": incomplete,
            "is_partial": bool(incomplete), "source": "AI Studio API (code/aes-matmul-lookalikes/runs/aes_gemini_run.py)", "results": rows,
        }, indent=2))


def run_with_rotation(m, model_id, keys, parse_layer):
    """Run one model, moving to the next key when the current key's daily quota for it is used up, or when a
    request stalls (that request is not resent on the same key). Stops when every key is spent."""
    lock = OUT / "calls" / m["label"] / f".running_r{RUN}"   # one process per model and run: no call sent twice
    if lock.exists():
        pid = int(lock.read_text() or 0)
        try:
            os.kill(pid, 0)
            print(f"  {m['label']}: already running in process {pid}; skipped")
            return
        except (ProcessLookupError, ValueError):
            pass                                               # stale lock from a stopped process
    lock.parent.mkdir(parents=True, exist_ok=True)
    lock.write_text(str(os.getpid()))
    try:
        _rotate(m, model_id, keys, parse_layer)
    finally:
        lock.unlink(missing_ok=True)


def _rotate(m, model_id, keys, parse_layer):
    for key_var, key in keys:
        print(f"  {m['label']}: using {key_var}")
        try:
            run_model(m, model_id, key, parse_layer, key_var)
            print(f"  {m['label']}: complete")
            return
        except DailyCap as e:
            print(f"  {m['label']}: daily quota reached on {key_var} ({e})")
        except ModelStopped:
            print(f"  {m['label']}: request failed on {key_var}")
    print(f"  {m['label']}: all keys spent; re-run tomorrow to continue from where it stopped.")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--list", action="store_true", help="list the Gemini models the first key can call, then exit")
    ap.add_argument("--models", help="comma-separated labels from the config to run (default: all)")
    ap.add_argument("--key-vars", default=",".join(CFG["key_vars"]),
                    help="comma-separated key variable names (environment or env_file), used in this order")
    ap.add_argument("--runs", default=str(CFG["run_num"]),
                    help="repeat numbers to run, e.g. 1 or 2-5 (run 1 is the original single run)")
    args = ap.parse_args()
    lo, _, hi = args.runs.partition("-")
    runs = range(int(lo), int(hi or lo) + 1)
    keys = [(v, api_key(v)) for v in args.key_vars.split(",")]   # values are never printed
    if args.list:
        for m in sorted(list_models(keys[0][1]), key=lambda m: m["name"]):
            if "generateContent" in m.get("supportedGenerationMethods", []):
                print(f"{m['name']:45} {m.get('displayName', '')}")
        return
    models = [m for m in CFG["models"] if not args.models or m["label"] in args.models.split(",")]
    ids = resolve(models, keys[0][1])
    parse_layer = load_parser()
    global RUN
    for RUN in runs:
        for m in models:
            print(f"{m['label']} run {RUN} -> {ids[m['label']]}")
            run_with_rotation(m, ids[m["label"]], keys, parse_layer)
            write_results(m, ids[m["label"]])


if __name__ == "__main__":
    main()
