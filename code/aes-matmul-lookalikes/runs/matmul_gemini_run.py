"""Run the 73-benchmark's matmult-int on Gemini through the AI Studio API (one run, 12 requests per model).

Uses code/aes-matmul-lookalikes/runs/aes_gemini_run.py for everything about the API (streaming, retries, key rotation, saved responses, the
one-process-per-model lock) and replaces only the prompt: each prompt comes from the 73-benchmark's own
f73.prompting.build_prompts (same main templates and GenC inputs as its other runs), and answers are parsed with
f73.parsing.scores.parse_layer. Settings: code/aes-matmul-lookalikes/config/matmul_gemini.yaml. Keys are read from GEMINI_API_KEY_*
(environment or code/configs/.env) and never printed. Re-running resumes: answered requests are skipped.

Run from the project root, with the 73-benchmark's interpreter and source on the path (the researcher runs this):
    P="env PYTHONPATH=/home/ananyaa/Research/firmware/firmware-73-benchmark/src /home/ananyaa/miniconda3/envs/firmware/bin/python"
    $P code/aes-matmul-lookalikes/runs/matmul_gemini_run.py --dry-run     # builds and counts the prompts; sends nothing, needs no key
    $P code/aes-matmul-lookalikes/runs/matmul_gemini_run.py               # sends them (all models in the config)
    $P code/aes-matmul-lookalikes/runs/matmul_gemini_run.py --models Gemini_3.8_Flash
"""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
os.environ.setdefault("AES_GEMINI_CONFIG", "code/aes-matmul-lookalikes/config/matmul_gemini.yaml")   # before the import below
sys.path.insert(0, str(Path(__file__).resolve().parent))
import aes_gemini_run as runner  # noqa: E402

try:
    from f73 import prompting  # noqa: E402
    from f73.parsing.scores import parse_layer as f73_parse_layer  # noqa: E402
except ImportError as e:
    sys.exit(f"cannot import the 73-benchmark code ({e}). Run with its interpreter and PYTHONPATH: see the top of this file.")

_prompts: dict = {}


def build_prompt(variant: str, program: str, layer: str) -> str:
    """The 73-benchmark prompt for one (variant, algorithm, layer)."""
    if variant not in _prompts:
        _prompts[variant] = prompting.build_prompts(variant, only=[program])
    return _prompts[variant][program][layer]


runner.build_prompt = build_prompt           # run_model() looks this name up in its own module


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true", help="build and count the prompts, send nothing")
    ap.add_argument("--models", help="comma-separated labels from the config (default: all)")
    ap.add_argument("--key-vars", default=",".join(runner.CFG["key_vars"]),
                    help="comma-separated key variable names, used in this order")
    args = ap.parse_args()
    cfg = runner.CFG
    models = [m for m in cfg["models"] if not args.models or m["label"] in args.models.split(",")]

    if args.dry_run:
        n = 0
        for v in cfg["variants"]:
            for p in cfg["programs"]:
                for layer in cfg["layers"]:
                    n += 1
                    print(f"{v:20} {p:12} {layer:10} {len(build_prompt(v, p, layer)):>7} chars")
        print(f"{n} requests per model x {len(models)} models = {n * len(models)} requests "
              f"({', '.join(m['label'] for m in models)}). Nothing was sent.")
        return

    keys = [(v, runner.api_key(v)) for v in args.key_vars.split(",")]    # values are never printed
    ids = runner.resolve(models, keys[0][1])
    runner.RUN = cfg["run_num"]
    for m in models:
        print(f"{m['label']} run {runner.RUN} -> {ids[m['label']]}")
        runner.run_with_rotation(m, ids[m["label"]], keys, f73_parse_layer)
    print(f"answers in {runner.OUT / 'calls'}")


if __name__ == "__main__":
    main()
