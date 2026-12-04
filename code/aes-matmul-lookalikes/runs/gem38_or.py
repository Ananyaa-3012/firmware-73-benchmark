"""The 2 missing Gemini 3.8 Flash matmult-int calls (combined-stripped, confusion + diffusion), sent through OpenRouter.
Prompts: f73.prompting.build_prompts (same as the AI Studio run). Request body: f73.llm.client._payload, as the
73-benchmark sends it (reasoning on, temperature 0.2). Answers parsed with the sandbox parse_layer and saved next to
the AI Studio answers (same file layout, "source": "openrouter"). The key is read from OPENROUTER_API_KEY or the
73-benchmark env file and is never printed.
  P=/home/ananyaa/miniconda3/envs/firmware/bin/python
  $P gem38_or.py --dry-run     # builds the prompts, sends nothing
  $P gem38_or.py               # sends the 2 calls (skips answers already saved)
"""
import argparse, hashlib, importlib.util, json, os, sys, time, urllib.error, urllib.request
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path("/home/ananyaa/research-projects/firmware-73-benchmark")
F73_SRC = "/home/ananyaa/Research/firmware/firmware-73-benchmark/src"
SANDBOX = Path("/home/ananyaa/Research/firmware/Firmware_73_ClaudeCLI_Sandbox")
ENV_FILE = Path("/home/ananyaa/Research/firmware/Firmware_73_Benchmark/.env")
SLUG, LABEL, VARIANT, PROGRAM = "google/gemini-3.8-flash", "Gemini_3.8_Flash", "combined-stripped", "matmult-int"
OUT = ROOT / "reports/aes-matmul-lookalikes/matmult_int/gemini/calls" / LABEL / VARIANT
sys.path.insert(0, F73_SRC)
from f73 import prompting                      # noqa: E402
from f73.llm import client                     # noqa: E402


def key():
    k = os.environ.get("OPENROUTER_API_KEY")
    if not k and ENV_FILE.exists():
        for line in ENV_FILE.read_text().splitlines():
            line = line.strip().removeprefix("export ")
            if line.startswith("OPENROUTER_API_KEY="):
                k = line.split("=", 1)[1].strip().strip('"').strip("'")
    if not k:
        sys.exit("OPENROUTER_API_KEY not found (environment or the env file)")
    return k


def call(body, k):
    for attempt in range(5):
        req = urllib.request.Request("https://openrouter.ai/api/v1/chat/completions", method="POST",
                                     headers={"Content-Type": "application/json", "Authorization": f"Bearer {k}"},
                                     data=json.dumps({"model": SLUG, **body}).encode())
        try:
            with urllib.request.urlopen(req, timeout=1800) as r:
                resp = json.loads(r.read())
            if resp.get("choices", [{}])[0].get("message", {}).get("content"):
                return resp
            print("  empty answer, retrying"); time.sleep(20)
        except urllib.error.HTTPError as e:
            print(f"  HTTP {e.code} (attempt {attempt + 1})")
            if e.code not in (429, 500, 502, 503, 504):
                return None
            time.sleep(min(180, 15 * 2 ** attempt))
    return None


def main():
    ap = argparse.ArgumentParser(); ap.add_argument("--dry-run", action="store_true"); a = ap.parse_args()
    prompts = prompting.build_prompts(VARIANT, only=[PROGRAM])[PROGRAM]
    spec = importlib.util.spec_from_file_location("sandbox_scores", SANDBOX / "engine/f73/parsing/scores.py")
    mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
    k = None if a.dry_run else key()
    for layer in ("confusion", "diffusion"):
        path = OUT / f"matmult-int.{layer}.json"
        prompt = prompts[layer]
        if a.dry_run:
            print(f"{layer}: prompt {len(prompt)} chars -> {SLUG}; would write {path.relative_to(ROOT)}"); continue
        if path.exists() and json.loads(path.read_text()).get("status") == "ok":
            print(f"{layer}: already saved, skipped"); continue
        ctx = {"model_key": LABEL, "variant": VARIANT, "session_id": f"{LABEL}:{VARIANT}", "cache_write": False}
        body = client._payload(prompt, {"api": "openrouter", "reasoning": True, "temperature": 0.2, "model_id": SLUG}, ctx)
        body.pop("model")
        t0 = time.time(); resp = call(body, k)
        if resp is None:
            print(f"{layer}: FAILED, nothing saved"); continue
        answer = resp["choices"][0]["message"]["content"]; parsed = mod.parse_layer(layer, answer)
        OUT.mkdir(parents=True, exist_ok=True)
        path.with_suffix(".response.json").write_text(json.dumps(resp, indent=2))
        path.write_text(json.dumps({
            "model_label": LABEL, "model_id": SLUG, "variant": VARIANT, "program": PROGRAM, "layer": layer,
            "status": "ok", "source": "openrouter", "prompt_sha256": hashlib.sha256(prompt.encode()).hexdigest(),
            "prompt_chars": len(prompt), "answer": answer, "parsed": parsed, "usage": resp.get("usage"),
            "provider": resp.get("provider"), "wall_s": round(time.time() - t0, 1),
            "finished_at": datetime.now(timezone.utc).isoformat(timespec="seconds")}, indent=2))
        print(f"{layer}: score={parsed['score']} saved")


if __name__ == "__main__":
    main()
