"""IR pipeline as a single left-to-right row for the slide deck, in Google colours and LaTeX's
Computer Modern fonts (matplotlib's bundled cmss10/cmb10; no LaTeX install needed).

Run:
    "$RESEARCH_PIPELINE_ENV/bin/python" reports/f73-benchmark/pitch_deck/plotting/pipeline_ir.py
Writes ../figures/F17_pipeline_ir.png.
"""

from __future__ import annotations

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch

HERE = Path(__file__).resolve().parent
OUT = HERE.parent / "figures" / "F17_pipeline_ir.png"

TTF = Path(matplotlib.get_data_path()) / "fonts" / "ttf"
for name in ("cmss10.ttf", "cmb10.ttf"):
    font_manager.fontManager.addfont(str(TTF / name))
BODY, BOLD = ["cmss10", "DejaVu Sans"], ["cmb10", "DejaVu Sans"]

BLUE = RED = YELLOW = GREEN = "#000000"   # black and white
INK, MUTED = "#000000", "#000000"

# (title, one short line, colour); the arrow labels carry the steps between boxes
BOXES = [("C program", "73 programs", BLUE),
         ("Binary", "", RED),
         ("LLVM IR", "target function", YELLOW),
         ("Prompt", "system prompt + IR", GREEN),
         ("LLM", "pseudocode, analysis", BLUE),
         ("Scores", "0-1, with reasoning", RED)]
ARROWS = ["compile -O3", "RetDec", "", "", "× 5 runs"]

W, H, GAP = 3.0, 1.2, 1.9


def main():
    fig, ax = plt.subplots(figsize=(16, 2.3), dpi=220)
    fig.patch.set_facecolor("white")
    n = len(BOXES)
    ax.set_xlim(-0.1, n * W + (n - 1) * GAP + 0.1)
    ax.set_ylim(-0.25, H + 0.25)
    ax.set_aspect("equal")
    ax.axis("off")
    for i, (title, line, colour) in enumerate(BOXES):
        x = i * (W + GAP)
        ax.add_patch(FancyBboxPatch((x, 0), W, H, boxstyle="round,pad=0,rounding_size=0.14",
                                    linewidth=1.8, edgecolor=colour, facecolor="white"))
        ax.text(x + W / 2, H * 0.62 if line else H / 2, title, ha="center", va="center", fontfamily=BOLD, fontsize=14, color=INK)
        if line:
            ax.text(x + W / 2, H * 0.30, line, ha="center", va="center", fontfamily=BODY, fontsize=10, color=MUTED)
        if i < n - 1:
            a, b = (x + W + 0.06, H / 2), (x + W + GAP - 0.06, H / 2)
            ax.add_patch(FancyArrowPatch(a, b, arrowstyle="-|>", mutation_scale=16, linewidth=1.6, color=INK))
            if ARROWS[i]:
                ax.text((a[0] + b[0]) / 2, H / 2 + 0.13, ARROWS[i], ha="center", va="bottom",
                        fontfamily=BODY, fontsize=10, color=MUTED)
    fig.savefig(OUT, facecolor="white", bbox_inches="tight", pad_inches=0.08)
    print(OUT)


if __name__ == "__main__":
    main()
