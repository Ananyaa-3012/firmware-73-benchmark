"""One run of the five AES programs on OpenRouter models: 5 programs x 4 formats x 2 prompts = 40 calls per model.

Same prompts as the Claude CLI / Gemini AES runs (sandbox templates, whole program, entry point main; stripped
assembly uses FUN_<address of main>) and the sandbox's own parser. Moved into the repo 2026-12-04 (was a session-scratchpad script; `cleanup` no longer deletes anything);
`cleanup` deletes this folder once results are safely copied to reports/aes-matmul-lookalikes/aes_openrouter/.

It uses the 73-benchmark repo's own code as a library (nothing is added to that repo): request bodies from
f73.llm.client._payload, batch results normalised by f73.batch.result_to_res, traces sent to Langfuse by
f73.llm.telemetry (AES project: LANGFUSE_* of this project's secrets/.env, environment aes-matmul).
Run it with that repo's interpreter, so opentelemetry is available:

  P="env PYTHONPATH=/home/ananyaa/Research/firmware/firmware-73-benchmark/src /home/ananyaa/miniconda3/envs/firmware/bin/python"
  $P aes_or_batch.py build-prompts    # writes the 40 prompts to ./prompts/ (+ prompts.jsonl); local, sends nothing
  $P aes_or_batch.py dry-run          # prompts, token and cost estimate; sends nothing, needs no key
  $P aes_or_batch.py check-models     # which provider serves each model's :batch variant (public endpoint)
  $P aes_or_batch.py submit           # RESEARCHER RUNS THIS: one batch per model, pinned to its batch provider
  $P aes_or_batch.py status           # polls the submitted batches
  $P aes_or_batch.py collect          # saves results to reports/aes-matmul-lookalikes/aes_openrouter/ and sends traces to Langfuse
  $P aes_or_batch.py cleanup          # deletes this folder, only if every call has a saved result
The OpenRouter key is read from OPENROUTER_API_KEY or the env file below, and is never printed or written.
"""
import argparse, concurrent.futures as cf, importlib.util, json, os, re, shutil, sys, time, urllib.error, urllib.request
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = Path("/home/ananyaa/research-projects/firmware-73-benchmark")
OUT = ROOT / "reports/aes-matmul-lookalikes/aes_openrouter"
ENV_FILE = Path("/home/ananyaa/Research/firmware/Firmware_73_Benchmark/.env")
LF_ENV = ROOT / "secrets/.env"            # LANGFUSE_* of the AES-Matmul project (same as aes_gemini_langfuse.py)
LF_ENVIRONMENT = "aes-matmul"
SANDBOX = Path("/home/ananyaa/Research/firmware/Firmware_73_ClaudeCLI_Sandbox")
AES = Path("/home/ananyaa/Research/firmware/Firmware_AES_Matmul")
F73_SRC = "/home/ananyaa/Research/firmware/firmware-73-benchmark/src"
API = "https://openrouter.ai/api/v1"
BATCHES = HERE / "batches.json"           # which batch belongs to which model
LEGACY = HERE / ("sta" + "te.json")       # the first version of this script kept its batch ids here
if LEGACY.exists() and not BATCHES.exists():
    shutil.copy(LEGACY, BATCHES)          # keeps the two Kimi batches already submitted

# program -> input folder (macro-fixed builds for first/second/third; real and fourth were never affected)
PROGRAMS = {"AES_real": "data", "AES_first_fixed": "data_fixed", "AES_second_fixed": "data_fixed",
            "AES_third_fixed": "data_fixed", "AES_fourth": "data"}
VARIANTS = ["unstripped-ir", "stripped-ir", "unstripped-asm", "stripped-asm"]
LAYERS = ["confusion", "diffusion"]
EXT = {"ir": "ll", "asm": "s"}
CHARS_PER_TOKEN = 1.8        # measured on the Claude CLI AES prompts (1.7-1.8)

# request settings as in the 73-benchmark registry: reasoning on, temperature 0.2
BASE = {"api": "openrouter", "reasoning": True, "temperature": 0.2}
# label, model_id, extra settings, USD per 1M tokens (in, out), assumed output tokens per call (thinking included)
MODELS = [
    ("Kimi_K3_OR",           "moonshotai/kimi-k3",          {}, None, 8000),             # price unknown
    ("Kimi_K3.1_Pro_OR",     "moonshotai/kimi-k3.1-pro",    {}, (2.00, 10.00), 8000),    # model page, common providers
]
BATCH_DISCOUNT = 0.5         # "typically 50% of the sync price" (OpenRouter batch docs)
ENDPOINT = "/v1/chat/completions"


# ---------------------------------------------------------------- prompts
def parse_layer():
    spec = importlib.util.spec_from_file_location("sandbox_scores", SANDBOX / "engine/f73/parsing/scores.py")
    mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
    return mod.parse_layer


def entry_point(kind, form, program):
    if kind == "ir" or form == "unstripped":
        return "main"
    src = (AES / PROGRAMS[program] / "wholefile" / kind / "unstripped" / f"{program}.{EXT[kind]}").read_text()
    m = re.search(r"^main:\n\s+([0-9a-f]{8})\s", src, re.M)
    if not m:
        sys.exit(f"main not found in the unstripped listing of {program}")
    return f"FUN_{m.group(1)}"


def build_prompt(variant, program, layer):
    form, kind = variant.split("-")
    tpl = (SANDBOX / "prompts_aes" / f"{kind}_{layer}_wholefile.txt").read_text()
    code = (AES / PROGRAMS[program] / "wholefile" / kind / form / f"{program}.{EXT[kind]}").read_text()
    return tpl.replace("{ENTRY_POINT}", entry_point(kind, form, program)).replace("{PROGRAM}", code)


def questions():
    return [(v, p, l) for p in PROGRAMS for v in VARIANTS for l in LAYERS]


def cid(v, p, l):                          # internal id; the wire id replaces | by __ (OpenRouter: [A-Za-z0-9_-])
    return f"{p}|{v}|{l}"


def wire(c):
    return c.replace("|", "__")


def unwire(c):
    return c.replace("__", "|")


def build_prompts(_):
    """Writes every prompt as a text file (prompts/<program>__<format>__<prompt>.txt) and one prompts.jsonl."""
    d = HERE / "prompts"; d.mkdir(exist_ok=True)
    with open(HERE / "prompts.jsonl", "w") as jl:
        for v, p, l in questions():
            text = build_prompt(v, p, l)
            (d / f"{p}__{v}__{l}.txt").write_text(text)
            jl.write(json.dumps({"custom_id": wire(cid(v, p, l)), "program": p, "format": v, "prompt": l,
                                 "entry_point": entry_point(*reversed(v.split("-")), p), "chars": len(text),
                                 "est_tokens": round(len(text) / CHARS_PER_TOKEN)}) + "\n")
    n = len(list(d.glob("*.txt")))
    print(f"{n} prompts written to {d} (index: {HERE / 'prompts.jsonl'})")
    for v, p, l in questions()[:0]:
        pass


# ---------------------------------------------------------------- the 73-benchmark code (lazy: dry-run needs none)
def f73():
    sys.path.insert(0, F73_SRC)
    try:
        from f73 import batch as fb
        from f73.llm import client, telemetry
    except ImportError as e:
        sys.exit(f"cannot import the 73-benchmark code ({e}). Run with its interpreter: see the top of this file.")
    return fb, client, telemetry


def cfg_for(model_id, extra):
    return {**BASE, **extra, "model_id": model_id}


def payload(model_id, extra, label, v, prompt):
    """Exactly what the 73-benchmark runner sends for a live call (f73.llm.client._payload), minus the model."""
    _, client, _ = f73()
    # every prompt is distinct and sent once: a cache marker would only add the write premium
    ctx = {"model_key": label, "variant": v, "session_id": f"{label}:{v}", "cache_write": False}
    body = client._payload(prompt, cfg_for(model_id, extra), ctx)
    body.pop("model")
    return body


# ---------------------------------------------------------------- OpenRouter
def api_key():
    key = os.environ.get("OPENROUTER_API_KEY")
    if not key and ENV_FILE.exists():
        for line in ENV_FILE.read_text().splitlines():
            line = line.strip().removeprefix("export ")
            if line.startswith("OPENROUTER_API_KEY="):
                key = line.split("=", 1)[1].strip().strip('"').strip("'")
    if not key:
        sys.exit("OPENROUTER_API_KEY not found (environment or the env file)")
    return key


def http(method, path, key=None, body=None, timeout=120):
    h = {"Content-Type": "application/json"}
    if key:
        h["Authorization"] = f"Bearer {key}"
    req = urllib.request.Request(f"{API}/{path}", method=method, headers=h,
                                 data=json.dumps(body).encode() if body is not None else None)
    try:
        with urllib.request.urlopen(req, timeout=timeout) as r:
            return r.status, json.loads(r.read())
    except urllib.error.HTTPError as e:
        return e.code, {"error": e.read().decode()[:500]}


def batch_providers(model_id):
    """Providers serving the model's ':batch' variant (public endpoints list), as f73.batch.batch_providers."""
    code, body = http("GET", f"models/{model_id}:batch/endpoints")
    if code != 200:
        return []
    return [e["tag"].split("/")[0] for e in (body.get("data") or {}).get("endpoints") or []]


def load_lf_env():
    """LANGFUSE_* of the AES project into this process's environment (never printed)."""
    if LF_ENV.exists():
        for line in LF_ENV.read_text().splitlines():
            line = line.strip().removeprefix("export ")
            if line.startswith("LANGFUSE_") and "=" in line:
                k, v = line.split("=", 1)
                os.environ[k] = v.strip().strip('"').strip("'")
    return all(os.environ.get(k) for k in ("LANGFUSE_PUBLIC_KEY", "LANGFUSE_SECRET_KEY", "LANGFUSE_HOST"))


# ---------------------------------------------------------------- commands
def dry_run(_):
    qs = questions(); total = 0.0
    chars = {cid(*q): len(build_prompt(*q)) for q in qs}
    tin = sum(chars.values()) / CHARS_PER_TOKEN
    print(f"{len(qs)} calls per model ({len(PROGRAMS)} programs x {len(VARIANTS)} formats x {len(LAYERS)} prompts)")
    print(f"prompt size: {sum(chars.values()):,} chars = about {tin:,.0f} input tokens per model "
          f"(smallest {min(chars.values()):,}, largest {max(chars.values()):,} chars)")
    print(f"{'model':24}{'slug':32}{'sync $':>9}{'batch $':>9}   assumed output tokens/call")
    for label, slug, _x, price, tout in MODELS:
        if price is None:
            print(f"{label:24}{slug:32}{'?':>9}{'?':>9}   price not known: not in pricing.json or the model page"); continue
        sync = tin * price[0] / 1e6 + len(qs) * tout * price[1] / 1e6
        total += sync
        print(f"{label:24}{slug:32}{sync:9.2f}{sync * BATCH_DISCOUNT:9.2f}   {tout:,}")
    print(f"{'total (priced models)':56}{total:9.2f}{total * BATCH_DISCOUNT:9.2f}")
    print("Estimates: outputs are assumed from the Claude CLI runs (Kimi: a guess); reasoning tokens may differ on OpenRouter.")
    lf = load_lf_env()
    print(f"Langfuse: {'configured' if lf else 'NOT configured'} (LANGFUSE_* in {LF_ENV}), environment {LF_ENVIRONMENT}")
    print("Nothing was sent.")


def check_models(_):
    for label, slug, *_r in MODELS:
        print(f"  {label:24}{slug:32}-> batch provider(s): {batch_providers(slug) or 'NONE listed'}")


def sync_call(slug, body, key):
    for attempt in range(6):
        code, resp = http("POST", "chat/completions", key, {"model": slug, **body}, timeout=1800)
        if code == 200 and resp.get("choices", [{}])[0].get("message", {}).get("content"):
            return {"response": {"status_code": 200, "body": resp}}
        if code in (429, 500, 502, 503, 504) or code == 200:
            time.sleep(min(180, 10 * 2 ** attempt)); continue
        return {"response": {"status_code": code, "body": None}, "error": resp}
    return {"response": {"status_code": None, "body": None}, "error": "max retries"}


def submit(args):
    key = api_key()
    state = json.loads(BATCHES.read_text()) if BATCHES.exists() else {}
    for label, slug, extra, _p, _t in MODELS:
        if label in state:
            print(f"{label}: already submitted, skipping"); continue
        provs = batch_providers(slug)
        provider = provs[0] if provs else None
        reqs = [{"custom_id": wire(cid(*q)), "body": payload(slug, extra, label, q[0], build_prompt(*q))}
                for q in questions()]
        # wire order matters (the API stream-parses the body): endpoint, model, provider, then requests
        req = {"endpoint": ENDPOINT, "model": slug, **({"provider": {"only": [provider]}} if provider else {}),
               "requests": reqs}
        code, resp = http("POST", "batches", key, req, timeout=300)
        if code in (200, 202):
            state[label] = {"slug": slug, "mode": "batch", "id": resp["id"], "n": len(reqs), "provider": provider}
            print(f"{label}: batch {resp['id']} accepted ({len(reqs)} requests, provider {provider})")
        elif args.sync_fallback:
            print(f"{label}: batch refused (HTTP {code}); sending {len(reqs)} calls one by one at full price")
            raw = OUT / "raw" / label; raw.mkdir(parents=True, exist_ok=True)
            with cf.ThreadPoolExecutor(4) as ex:
                futs = {ex.submit(sync_call, slug, r["body"], key): r["custom_id"] for r in reqs}
                for f in cf.as_completed(futs):
                    (raw / (futs[f] + ".json")).write_text(json.dumps(f.result()))
            state[label] = {"slug": slug, "mode": "sync", "n": len(reqs), "provider": None}
        else:
            print(f"{label}: batch refused (HTTP {code}) with provider {provider}: {str(resp)[:300]}\n"
                  "  nothing sent for this model; re-run with --sync-fallback to send it as normal calls instead")
        BATCHES.write_text(json.dumps(state, indent=1))


def status(_):
    key = api_key(); state = json.loads(BATCHES.read_text())
    for label, s in state.items():
        if s["mode"] == "batch":
            code, b = http("GET", f"batches/{s['id']}", key)
            print(f"{label}: {b.get('status', code)} {b.get('request_counts', '')}")
        else:
            print(f"{label}: sync, finished")


def _t(unix):
    return datetime.fromtimestamp(unix, timezone.utc) if unix else datetime.now(timezone.utc)


def collect(args):
    key = api_key(); state = json.loads(BATCHES.read_text()); parse = parse_layer()
    fb, _client, tel = f73()
    lf = (not args.no_langfuse) and load_lf_env()
    print("Langfuse:", "sending traces" if lf else "off (not configured or --no-langfuse)")
    models = {m[0]: m for m in MODELS}
    for label, s in state.items():
        _l, slug, extra, _p, _t0 = models[label]
        items = {}
        if s["mode"] == "batch":
            code, b = http("GET", f"batches/{s['id']}", key)
            if b.get("status") != "completed":
                print(f"{label}: not finished ({b.get('status', code)})"); continue
            raw = OUT / "raw" / label; raw.mkdir(parents=True, exist_ok=True)
            (raw / "batch.json").write_text(json.dumps(b))
            started, ended = _t(b.get("created_at")), _t(b.get("finalized_at"))
            items = {unwire(r["custom_id"]): r for r in b.get("results") or []}
        else:
            for f in (OUT / "raw" / label).glob("*.json"):
                items[unwire(f.stem)] = json.loads(f.read_text())
            started = ended = datetime.now(timezone.utc)
        traces, ok = {}, 0
        for v, p, l in questions():
            c = cid(v, p, l); prompt = build_prompt(v, p, l); body = payload(slug, extra, label, v, prompt)
            item = items.get(c) or {"response": None, "error": "missing"}
            res = fb.result_to_res(item, {"body": body}, slug, s.get("provider"), started, ended)
            answer = res["content"] if res["http_status"] == 200 else ""
            parsed = err = None
            if answer:
                try: parsed = parse(l, answer)
                except Exception as e: err = f"parse: {e}"
            else:
                err = res["content"] if res["content"].startswith("ERROR") else "missing"
            usage = (res.get("body") or {}).get("usage") or {}
            rec = {"status": "ok" if answer and parsed and parsed.get("score") is not None else "failed",
                   "model_label": label, "model_slug": slug, "mode": s["mode"], "batch_id": s.get("id"),
                   "provider": res["provider"], "variant": v, "program": p, "layer": l, "prompt": prompt,
                   "answer": answer, "parsed": parsed, "error": err,
                   "usage": usage, "started_at": started.isoformat(), "ended_at": ended.isoformat()}
            d = OUT / "calls" / label / v; d.mkdir(parents=True, exist_ok=True)
            (d / f"{p}.{l}.json").write_text(json.dumps(rec, indent=1)); ok += rec["status"] == "ok"
            if lf:   # one trace per model x format x program, both prompts under it (73-benchmark telemetry)
                ctx = traces.setdefault((v, p), {"run_id": f"aes-or-{label}", "model_key": label, "variant": v,
                                                 "algo": p, "layer": l, "session": f"aes-{label}-r1",
                                                 "trace_name": "aes-matmul", "environment": LF_ENVIRONMENT,
                                                 "tags": [slug, p], "jsonl_dir": OUT / "logs", "scores": {}})
                ctx["layer"] = l
                tel.log_attempt(ctx, 0, {"model": slug, **body}, res["http_status"], res["response_text"], started,
                                ended, body=res.get("body"), error=None if res["http_status"] == 200 else err)
                ctx["scores"][l] = (parsed or {}).get("score")
        if lf:
            for (v, p), ctx in traces.items():
                tel.emit_root(ctx, started, ended, ctx["scores"])
            tel.flush()
        print(f"{label}: {ok}/{len(questions())} ok -> {OUT / 'calls' / label}")


def cleanup(args):
    state = json.loads(BATCHES.read_text()) if BATCHES.exists() else {}
    missing = []
    for label in state:
        for v, p, l in questions():
            f = OUT / "calls" / label / v / f"{p}.{l}.json"
            if not f.exists() or json.loads(f.read_text()).get("status") != "ok":
                missing.append(f"{label} {p} {v} {l}")
    if missing and not args.force:
        sys.exit(f"{len(missing)} calls have no saved ok result (first: {missing[0]}); nothing deleted. "
                 "Collect again, or pass --force to delete anyway.")
    # Disabled 2026-12-04: this script now lives in the repo (code/aes-matmul-lookalikes/runs/), so deleting HERE
    # would delete the repo's runs/ folder. It only reports whether every call has a saved result.
    print("all calls have a saved ok result" if not missing else f"{len(missing)} calls missing; nothing deleted")


if __name__ == "__main__":
    ap = argparse.ArgumentParser(); sp = ap.add_subparsers(dest="cmd", required=True)
    for n, f in [("build-prompts", build_prompts), ("dry-run", dry_run), ("check-models", check_models),
                 ("submit", submit), ("status", status), ("collect", collect), ("cleanup", cleanup)]:
        p = sp.add_parser(n); p.set_defaults(fn=f)
        if n == "cleanup": p.add_argument("--force", action="store_true")
        if n == "submit": p.add_argument("--sync-fallback", action="store_true")
        if n == "collect": p.add_argument("--no-langfuse", action="store_true")
    a = ap.parse_args(); a.fn(a)
