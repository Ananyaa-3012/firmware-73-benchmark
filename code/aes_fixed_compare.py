"""Compare every model's scores on the original AES_first/second/third (ShiftRows macro bug) with the macro-fixed copies,
next to the measured avalanche of both builds.

Original runs: the Gemini and Claude sources in code/configs/aes_dynamic.yaml `llm_results` that are limited to
AES_real/AES_fourth there (their other programs are the buggy ones); fixed runs: the remaining sources.
Writes <out_dir>/fixed_vs_buggy.csv (one row per model x code form x program x layer) and prints the IR means.

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes_fixed_compare.py
"""

from __future__ import annotations

import csv
import json
import statistics as st
from collections import defaultdict
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
CFG = yaml.safe_load((ROOT / "code/configs/aes_dynamic.yaml").read_text())
OUT = ROOT / CFG["out_dir"]
PROGS = ["AES_first", "AES_second", "AES_third"]
FORMS = ["unstripped-ir", "stripped-ir", "unstripped-asm", "stripped-asm"]
LAYERS = ["confusion", "diffusion"]


def load():
    """{(build, model, form, program, layer): [scores over runs]}, build = 'buggy' or 'fixed'."""
    out = defaultdict(list)
    for src in CFG["llm_results"]:
        build = "buggy" if "programs" in src else "fixed"
        root = Path(src["path"]) if Path(src["path"]).is_absolute() else ROOT / src["path"]
        for f in sorted(p for p in root.rglob("*_r*.json") if p.stem.startswith(p.parent.name + "_r")):
            d = json.loads(f.read_text())
            for r in d["results"]:
                prog = CFG["rename"].get(r["filename"], r["filename"])
                if prog in PROGS:
                    out[(build, d["model_label"], d["variant"], prog, "confusion")].append(float(r["confusion_score"]))
                    out[(build, d["model_label"], d["variant"], prog, "diffusion")].append(float(r["diffusion_score"]))
    return out


def main():
    scores = load()
    dyn = json.loads((OUT / "dynamic_results.json").read_text())["programs"]
    rows = []
    for m in CFG["models"]:
        for form in FORMS:
            for p in PROGS:
                for layer in LAYERS:
                    b, fx = scores.get(("buggy", m["label"], form, p, layer)), scores.get(("fixed", m["label"], form, p, layer))
                    if b or fx:
                        rows.append({"model": m["label"], "form": form, "program": p, "layer": layer,
                                     "buggy_mean": round(st.mean(b), 3) if b else None, "buggy_runs": len(b or []),
                                     "fixed_mean": round(st.mean(fx), 3) if fx else None, "fixed_runs": len(fx or []),
                                     "fixed_min": min(fx) if fx else None, "fixed_max": max(fx) if fx else None})
    with open(OUT / "fixed_vs_buggy.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
    print(f"wrote {(OUT / 'fixed_vs_buggy.csv').relative_to(ROOT)} ({len(rows)} rows)")

    for layer in LAYERS:
        print(f"\n{layer}, IR mean (original -> fixed)")
        for m in CFG["models"]:
            cells = []
            for p in PROGS:
                rs = [r for r in rows if r["model"] == m["label"] and r["program"] == p and r["layer"] == layer
                      and r["form"].endswith("-ir")]
                b, fx = st.mean(r["buggy_mean"] for r in rs), st.mean(r["fixed_mean"] for r in rs)
                cells.append(f"{p[4:]:6s} {b:.2f} -> {fx:.2f}")
            print(f"  {m['short']:22s} " + " | ".join(cells))
    print("\nmeasured plaintext avalanche (original -> fixed):")
    for orig, fixed in (("AES_first", "AES_first_fixed"), ("AES_second", "AES_second_fixed"),
                        ("AES_third_m0", "AES_third_fixed_m0")):
        print(f"  {orig:13s} {dyn[orig]['plaintext']['avalanche']:.3f} -> {dyn[fixed]['plaintext']['avalanche']:.3f}")


if __name__ == "__main__":
    main()
