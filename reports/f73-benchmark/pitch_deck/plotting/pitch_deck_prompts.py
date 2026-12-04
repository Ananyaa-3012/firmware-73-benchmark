"""Render the IR confusion and diffusion prompt templates side by side, in LaTeX's Computer Modern
typewriter face (matplotlib's bundled cmtt10/cmb10 fonts; no LaTeX install needed).

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" reports/f73-benchmark/pitch_deck/plotting/pitch_deck_prompts.py
Writes ../figures/F16_ir_prompts.png (settings in pitch_deck.yaml next to this file). The prompt text is read verbatim from the templates.
"""

from __future__ import annotations

import textwrap
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
import yaml

HERE = Path(__file__).resolve().parent
CFG = yaml.safe_load((HERE / "pitch_deck.yaml").read_text())
P = CFG["prompts_figure"]
S = CFG["style"]

TTF = Path(matplotlib.get_data_path()) / "fonts" / "ttf"
for name in ("cmtt10.ttf", "cmb10.ttf"):
    font_manager.fontManager.addfont(str(TTF / name))
MONO = ["cmtt10", "DejaVu Sans Mono"]  # DejaVu only fills glyphs Computer Modern lacks (e.g. ≤, ∈, •)


def lines_of(path):
    out = []
    for raw in Path(path).read_text().splitlines():
        if raw and set(raw) == {"─"}:
            out.append(None)  # section rule, drawn as a line
            continue
        indent = len(raw) - len(raw.lstrip(" "))
        wrapped = textwrap.wrap(raw, P["wrap"], subsequent_indent=" " * (indent + 2),
                                drop_whitespace=False) or [""]
        out.extend(w.rstrip() for w in wrapped)
    return out


def main():
    cols = [(title, lines_of(path)) for title, path in P["templates"].items()]
    n = max(len(l) for _, l in cols)
    lh = P["line_height_in"]
    fig = plt.figure(figsize=(P["width_in"], n * lh + 1.1), dpi=S["dpi"])
    fig.patch.set_facecolor("white")
    H = fig.get_figheight()
    for c, (title, lines) in enumerate(cols):
        x0 = 0.03 + c * 0.5
        fig.text(x0, 1 - 0.35 / H, title, fontfamily="cmb10", fontsize=P["title_size"], va="top", color="#111111")
        y = 1 - 0.8 / H
        for ln in lines:
            if ln is None:
                fig.add_artist(plt.Line2D([x0, x0 + 0.44], [y - lh * 0.45 / H] * 2, color="#9a9a9a", linewidth=0.7))
            else:
                color = S["diffusion"] if "{" in ln and "}" in ln and ln.strip().startswith(("{IR", "{CALL", "- Function")) else "#1a1a1a"
                fig.text(x0, y, ln, fontfamily=MONO, fontsize=P["font_size"], va="top", color=color)
            y -= lh / H
    fig.add_artist(plt.Line2D([0.5, 0.5], [0.02, 1 - 0.3 / H], color="#cfcfcf", linewidth=0.8))
    out = (HERE / CFG["output_dir"]).resolve() / "figures" / "F16_ir_prompts.png"
    fig.savefig(out, facecolor="white")
    print(out)


if __name__ == "__main__":
    main()
