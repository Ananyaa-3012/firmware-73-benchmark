"""Turn selected model answers (the JSON each model returned) into small LaTeX listings for the AES deck.

For each trace: the score fields, plus the reasoning field(s) that contain a chosen phrase, verbatim; long strings are
cut around the phrase with [...]; the phrase itself is highlighted. Writes <report_dir>/traces/<name>.tex.

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/deck/aes_trace_snippets.py
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[3]
CFG = yaml.safe_load((ROOT / "code/aes-matmul-lookalikes/config/aes_dynamic.yaml").read_text())
OUT = ROOT / CFG["report_dir"] / "traces"
WIDTH = 110   # characters kept around the phrase in a long string

# name, model label, run, variant, program (as stored), layer, phrase to highlight (must occur verbatim in the answer)
TRACES = [
    ("t1_opus_second", "Claude_Opus_5.5_CLI", 2, "unstripped-ir", "AES_second_fixed", "confusion",
     "There is no S-box in the reachable path"),
    ("t2_lite_second", "Gemini_3.5_Flash_Lite", 1, "unstripped-ir", "AES_second_fixed", "confusion",
     "The code implements a complete AES-128 block cipher"),
    ("t3_opus_second_diff", "Claude_Opus_5.5_CLI", 2, "stripped-ir", "AES_second_fixed", "diffusion",
     "selection-only and carries never reach lower bits"),
    ("t4_gemini38_first_diff", "Gemini_3.8_Flash", 1, "unstripped-ir", "AES_first_fixed", "diffusion",
     "achieves full avalanche across all 128 output bits"),
    ("t5_opus_fourth", "Claude_Opus_5.5_CLI", 1, "unstripped-ir", "AES_fourth", "confusion",
     "uses affine 3x+7 instead of SubBytes"),
    ("t6_gemini38_fourth", "Gemini_3.8_Flash", 1, "unstripped-ir", "AES_fourth", "confusion",
     "rounds apply non-linear operations"),
    ("t7_sonnet_third", "Claude_Sonnet_5.5_CLI", 2, "unstripped-ir", "AES_third_fixed", "confusion",
     "key schedule is skipped, so g_W_key stays all zeros"),
]
SCORE_KEYS = {"confusion": ["confusion_score", "key_dependence_evidence"],
              "diffusion": ["diffusion_score", "diffusion_level"]}


def parse(answer: str) -> dict:
    m = re.search(r"\{.*\}", answer, re.S)
    return json.loads(m.group(0))


def cut(s: str, phrase: str) -> str:
    if len(s) <= 2 * WIDTH:
        return s
    i = s.find(phrase)
    if i < 0:
        return s[:WIDTH] + " [...]"
    a, b = max(0, i - WIDTH // 2), min(len(s), i + len(phrase) + WIDTH // 2)
    return ("[...] " if a else "") + s[a:b] + (" [...]" if b < len(s) else "")


def find_fields(d: dict, phrase: str, prefix="") -> list[tuple[str, str]]:
    """(key path, string) for every string value containing the phrase."""
    out = []
    for k, v in (d.items() if isinstance(d, dict) else enumerate(d)):
        path = f"{prefix}.{k}" if prefix else str(k)
        if isinstance(v, str) and phrase in v:
            out.append((path, v))
        elif isinstance(v, (dict, list)):
            out += find_fields(v, phrase, path)
    return out


def tex_escape_listing(s: str) -> str:
    return s.replace("(*", "( *").replace("*)", "* )")


def esc(s: str) -> str:   # for text inside the highlight escape
    for a, b in [("\\", r"\textbackslash{}"), ("{", r"\{"), ("}", r"\}"), ("_", r"\_"), ("%", r"\%"), ("&", r"\&"),
                 ("#", r"\#"), ("$", r"\$"), ("^", r"\^{}"), ("~", r"\~{}")]:
        s = s.replace(a, b)
    return s


def load_calls():
    """{(model label, run, variant, program, layer): {"answer", "score"}} for every ok call in CFG["calls"]."""
    calls = {}
    for root in CFG["calls"]["gemini"]:          # <model>/[r<N>/]<variant>/<program>.<layer>.json
        root = ROOT / root
        for path in root.rglob("*.json"):
            if path.name.endswith(".response.json"):
                continue
            rec = json.loads(path.read_text())
            if rec.get("status") != "ok":
                continue
            run_dir = path.relative_to(root).parts[1]
            run = int(run_dir[1:]) if run_dir.startswith("r") and run_dir[1:].isdigit() else 1
            calls[(rec["model_label"], run, rec["variant"], rec["program"], rec["layer"])] = \
                {"answer": rec["answer"], "score": rec["parsed"].get("score")}
    for root in CFG["calls"]["claude"]:
        for path in Path(root).rglob("*.json"):
            rec = json.loads(path.read_text())
            if rec.get("schema") != "f73-claude-cli-call/1" or rec.get("status") != "ok":
                continue
            calls[(rec["label"], rec["run_num"], rec["variant"], rec["algo"], rec["layer"])] = \
                {"answer": rec["answer"], "score": rec["parsed"].get("score")}
    return calls


def main():
    calls = load_calls()
    OUT.mkdir(parents=True, exist_ok=True)
    for name, model, run, variant, program, layer, phrase in TRACES:
        c = calls[(model, run, variant, program, layer)]
        if phrase not in c["answer"]:
            sys.exit(f"{name}: phrase not found verbatim in the answer")
        d = parse(c["answer"])
        lines = ["{"]
        for k in SCORE_KEYS[layer]:
            if k in d:
                lines.append(f'  "{k}": {json.dumps(d[k])},')
        for path, val in find_fields(d, phrase):
            shown = tex_escape_listing(cut(val, phrase)).replace('"', '\\"')
            shown = shown.replace(phrase, "(*\\hl{" + esc(phrase) + "}*)")
            lines.append(f'  "{path}": "{shown}",')
        lines[-1] = lines[-1].rstrip(",")
        lines.append("}")
        header = f"{model.replace('_CLI', '').replace('_', ' ')} | {CFG['rename'].get(program, program)} | {variant} | {layer}"
        body = "\n".join(lines)
        (OUT / f"{name}.tex").write_text(
            "% generated by code/aes-matmul-lookalikes/deck/aes_trace_snippets.py from the saved model answer; do not edit\n"
            f"\\begin{{tracebox}}{{{esc(header)}}}\n\\begin{{lstlisting}}[style=trace]\n{body}\n\\end{{lstlisting}}\n\\end{{tracebox}}\n")
        print(f"{name}: {len(lines)} lines, score {c['score']}")


if __name__ == "__main__":
    main()
