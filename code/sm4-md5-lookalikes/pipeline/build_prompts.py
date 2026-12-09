#!/usr/bin/env python3
"""Fill the 4 templates (prompts/templates/<asm|ir>_<layer>.txt) with the WHOLE program text from
data/asm/ and data/ir/, one prompt per (program, view, layer) = programs x views x layers files in prompts/, plus prompts/manifest.csv
(file, program, view, layer, chars, sha256). run_llm.py only reads prompts/. Needs only pyyaml."""
import csv
import hashlib
import sys
from pathlib import Path

import yaml

# ---- settings: experiment folder, config, where templates/inputs/outputs live
ROOT = Path(__file__).resolve().parents[1]                              # code/sm4-md5-lookalikes/
CFG = yaml.safe_load((ROOT / "config" / "sm4_md5.yaml").read_text())
DATA = ROOT / CFG["data_dir"]                                           # data/ (asm/, ir/ in)
TEMPLATES = ROOT / CFG["templates_dir"]                                 # prompts/templates/
OUT = ROOT / CFG["prompts_dir"]                                         # prompts/ (filled prompts out)
PH = CFG["placeholders"]["program"]                                     # "{PROGRAM}"
EXT = {"asm": ".s", "ir": ".ll"}                                        # input file extension per view kind


def load_templates() -> dict:
    """Read the 4 templates and check each has the placeholder exactly once; return {(kind, layer): text}.

    Stops with a message if a template is missing, or if {PROGRAM} appears 0 times (the model would get no
    code) or more than once (the program would be pasted twice).
    """
    templates = {}
    for kind in EXT:
        for layer in CFG["layers"]:
            path = TEMPLATES / f"{kind}_{layer}.txt"
            if not path.is_file():
                sys.exit(f"missing template {path.relative_to(ROOT)}")
            text = path.read_text()
            if text.count(PH) != 1:
                sys.exit(f"{path.name}: {PH} must appear exactly once (found {text.count(PH)})")
            templates[(kind, layer)] = text
    return templates


def build(prog: str, view: str, layer: str, templates: dict) -> tuple[Path, str]:
    """Write one filled prompt to prompts/<PROGRAM>__<view>__<layer>.txt; return (path, prompt text).

    The whole input file (e.g. data/asm/stripped/SM4_first_O3.s) replaces {PROGRAM}. str.replace is used,
    not str.format: the templates contain JSON with { } braces that format() would try to fill.
    Stops if the input file is missing. Writes to .tmp and renames (all-or-nothing).
    """
    kind, strip = view.split("_")                                       # "asm_stripped" -> "asm", "stripped"
    src = DATA / kind / strip / f"{prog}{EXT[kind]}"
    if not src.is_file():
        sys.exit(f"missing input {src.relative_to(ROOT)} - run build_extract.sh first")
    prompt = templates[(kind, layer)].replace(PH, src.read_text())
    out = OUT / f"{prog}__{view}__{layer}.txt"
    tmp = out.with_suffix(".txt.tmp")
    tmp.write_text(prompt)
    tmp.replace(out)
    return out, prompt


def main() -> int:
    """Build all prompts (programs × views × layers from the config) and write prompts/manifest.csv.

    The manifest records each prompt's sha256; run_llm.py refuses to send a prompt whose file no longer
    matches it. Prints the count and the largest prompt (to check it fits every model's input limit).
    """
    templates = load_templates()                                        # check templates before writing anything
    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    for prog in CFG["programs"]:
        for view in CFG["views"]:
            for layer in CFG["layers"]:
                out, prompt = build(prog, view, layer, templates)
                rows.append({"file": out.name, "program": prog, "view": view, "layer": layer,
                             "chars": len(prompt),
                             "sha256": hashlib.sha256(prompt.encode()).hexdigest()})
    with open(OUT / "manifest.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    big = max(rows, key=lambda r: r["chars"])
    print(f"{len(rows)} prompts -> {OUT.relative_to(ROOT)}  (largest: {big['file']}, {big['chars']:,} chars "
          f"≈ {big['chars'] // 4:,} tokens)")
    return 0


if __name__ == "__main__":
    sys.exit(main())