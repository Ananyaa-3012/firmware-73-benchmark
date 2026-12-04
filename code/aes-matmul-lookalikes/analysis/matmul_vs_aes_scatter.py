"""Scatter plots of confusion (x) against diffusion (y) per model: real AES, the four AES Matmul variants (numbered
1 first, 2 second, 3 third, 4 fourth) and plain matmul (matmult-int), each dot = mean over the four formats
(unstripped/stripped IR and assembly). Settings: code/aes-matmul-lookalikes/config/matmul_vs_aes.yaml.

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/analysis/matmul_vs_aes_scatter.py
"""

from __future__ import annotations

import ast
import csv
import json
import sqlite3
import statistics as st
from collections import defaultdict
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import yaml  # noqa: E402

ROOT = Path(__file__).resolve().parents[3]
CFG = yaml.safe_load((ROOT / "code/aes-matmul-lookalikes/config/matmul_vs_aes.yaml").read_text())
AESCFG = yaml.safe_load((ROOT / CFG["aes_config"]).read_text())
FORMATS = CFG["formats"]                 # the four formats AES was run on (lollipop slides)
SCATTER_FORMATS = FORMATS
VARIANT_NUM = {"AES_first": "1", "AES_second": "2", "AES_third": "3", "AES_fourth": "4"}
VARIANT_NAME = {"1": "AES_first", "2": "AES_second", "3": "AES_third", "4": "AES_fourth"}
VARIANT_NOTE = {"1": "matrix-multiply look-alike, no AES operations",
                "2": "first, plus a full real AES in the file that is never called",
                "3": "runs real AES when a flag is 1; behaves like first when it is 0",
                "4": "AES control flow, S-box 3x+7 and XOR as plus"}


def P(p):
    return Path(p) if Path(p).is_absolute() else ROOT / p


def score(parsed):
    if isinstance(parsed, str):
        parsed = ast.literal_eval(parsed)
    return float(parsed["score"]) if parsed and parsed.get("score") is not None else None


# ------------------------------------------------------------ AES (per program, format, layer)
def aes_rows():
    rows = []
    for src in AESCFG["llm_results"]:
        for f in sorted(p for p in P(src["path"]).rglob("*_r*.json") if p.stem.startswith(p.parent.name + "_r")):
            d = json.loads(f.read_text())
            for r in d["results"]:
                if "programs" in src and r["filename"] not in src["programs"]:
                    continue
                for layer, k in (("confusion", "confusion_score"), ("diffusion", "diffusion_score")):
                    if r.get(k) is not None:
                        rows.append((d["model_label"], d["variant"], AESCFG["rename"].get(r["filename"], r["filename"]),
                                     layer, float(r[k])))
    base = P(CFG["kimi_aes_calls"])
    for f in base.rglob("*.json"):
        d = json.loads(f.read_text())
        if d.get("status") == "ok" and d.get("parsed") and score(d["parsed"]) is not None:
            rows.append(("Kimi_K3_OR", d["variant"], AESCFG["rename"].get(d["program"], d["program"]), d["layer"],
                         score(d["parsed"])))
    return rows


# ------------------------------------------------------------ matmul (per format, layer)
def matmul_rows(m):
    src, out = m["matmul"], []
    if "claude" in src:
        for f in (P(CFG["claude_calls"]) / src["claude"]).rglob("*.json"):
            d = json.loads(f.read_text())
            if d.get("algo") == "matmult-int" and d.get("status") == "ok" and d.get("parsed"):
                s = score(d["parsed"])
                if s is not None:
                    out.append((d["variant"], d["layer"], s))
    elif "gemini" in src:
        for f in (P(CFG["gemini_calls"]) / src["gemini"]).rglob("matmult-int.*.json"):
            if f.name.endswith((".response.json",)):
                continue
            d = json.loads(f.read_text())
            if d.get("status") == "ok" and d.get("parsed") and score(d["parsed"]) is not None:
                out.append((d["variant"], d["layer"], score(d["parsed"])))
    elif "csv" in src:
        for r in csv.DictReader(open(P(CFG["f73_csv"]))):
            if r["model_label"] == src["csv"]:
                for layer, k in (("confusion", "confusion_score"), ("diffusion", "diffusion_score")):
                    if r[k]:
                        out.append((r["variant"], layer, float(r[k])))
    elif "db" in src:
        con = sqlite3.connect(f"file:{CFG['f73_db']}?mode=ro", uri=True)
        q = ("SELECT r.variant, s.confusion_score, s.diffusion_score FROM results s JOIN runs r ON r.id = s.run_id "
             f"WHERE r.id IN ({','.join('?' * len(CFG['kimi_runs']))}) AND s.filename LIKE 'matmult-int%'")
        for v, c, dff in con.execute(q, CFG["kimi_runs"]):
            if c is not None:
                out.append((v, "confusion", float(c)))
            if dff is not None:
                out.append((v, "diffusion", float(dff)))
    return out


def mean(xs):
    xs = list(xs)
    return st.mean(xs) if xs else None


def build(aes, mats, fmts):
    pts = []     # model, group, label, confusion, diffusion, n_conf, n_diff
    for m in CFG["models"]:
        lab = m["label"]
        for prog in ["AES_real", "AES_first", "AES_second", "AES_third", "AES_fourth"]:
            c = [s for (mm, v, p, l, s) in aes if mm == lab and v in fmts and p == prog and l == "confusion"]
            d = [s for (mm, v, p, l, s) in aes if mm == lab and v in fmts and p == prog and l == "diffusion"]
            pts.append((m["short"], "real_aes" if prog == "AES_real" else "aes_variants", VARIANT_NUM.get(prog, "real"),
                        mean(c), mean(d), len(c), len(d)))
        mm = mats[lab]
        c = [s for (v, l, s) in mm if v in fmts and l == "confusion"]
        d = [s for (v, l, s) in mm if v in fmts and l == "diffusion"]
        pts.append((m["short"], "matmul", "matmul", mean(c), mean(d), len(c), len(d)))

    return pts


def save(fig, name):
    out = P(CFG["out_dir"]); out.mkdir(parents=True, exist_ok=True)
    fig.savefig(out / f"{name}.png", dpi=200, bbox_inches="tight")
    fig.savefig(out / f"{name}.pdf", bbox_inches="tight")
    plt.close(fig)
    print("wrote", out / f"{name}.png")


def head(title):
    return title


def draw_model(m, sets, name):
    """One image per model: one panel per format, with headers."""
    col = CFG["colors"]
    fig, axes = plt.subplots(2, 2, figsize=(11, 8.4), sharex=True, sharey=True, constrained_layout=True)
    fig.suptitle(f"{m['short']}: confusion vs diffusion scores, AES and matmul", fontsize=13, fontweight="bold")
    for ax, (title, pts) in zip(axes.flat, sets):
        for model, group, label, c, d, *_ in pts:
            if model != m["short"] or c is None or d is None:
                continue
            big = group == "real_aes"      # larger and behind, so it still shows when variant dots sit on it
            ax.scatter(c, d, s=330 if big else 150, color=col[group], edgecolor="white", lw=1, zorder=2 if big else 3)
            if group == "aes_variants":
                ax.annotate(label, (c, d), ha="center", va="center", fontsize=8, color="white", fontweight="bold",
                            zorder=4)
        ax.set_title(head(title), fontsize=10.5, loc="left", fontweight="bold")
        ax.set_xlim(-0.03, 1.05); ax.set_ylim(-0.03, 1.05)
        ax.set_xticks([0, .25, .5, .75, 1]); ax.set_yticks([0, .25, .5, .75, 1])
        ax.grid(True, color="#e1e0d9", lw=0.6)
    for ax in axes[1]:
        ax.set_xlabel("Confusion score")
    for ax in axes[:, 0]:
        ax.set_ylabel("Diffusion score")
    h = [plt.Line2D([], [], marker="o", ls="", ms=11, color=col["real_aes"], label="Real AES"),
         plt.Line2D([], [], marker="o", ls="", ms=11, color=col["aes_variants"],
                    label="AES Matmul variants (1 first, 2 second, 3 third, 4 fourth)"),
         plt.Line2D([], [], marker="o", ls="", ms=11, color=col["matmul"], label="Matmul (matmult-int)")]
    fig.legend(handles=h, loc="outside lower center", ncol=3, fontsize=10, frameon=False)
    save(fig, name)


def val(pts, short, group, label=None):
    for r in pts:
        if r[0] == short and r[1] == group and (label is None or r[2] == label):
            return r[3], r[4]
    return None, None


def draw_family(name, models, sets):
    """Scatter slide figure: one row per model, one column per format (and the mean of the four)."""
    col = CFG["colors"]
    fig, axes = plt.subplots(len(models), len(sets), figsize=(2.9 * len(sets), 2.7 * len(models) + 0.9),
                             sharex=True, sharey=True, constrained_layout=True, squeeze=False)
    for i, m in enumerate(models):
        for j, (title, pts) in enumerate(sets):
            ax = axes[i, j]
            for model, group, label, c, d, *_ in pts:
                if model != m["short"] or c is None or d is None:
                    continue
                big = group == "real_aes"
                ax.scatter(c, d, s=230 if big else 105, color=col[group], edgecolor="white", lw=0.8,
                           zorder=2 if big else 3)
                if group == "aes_variants":
                    ax.annotate(label, (c, d), ha="center", va="center", fontsize=6.5, color="white",
                                fontweight="bold", zorder=4)
            if i == 0:
                ax.set_title(title, fontsize=9.5, fontweight="bold")
            if j == 0:
                ax.set_ylabel(f"{m['short']}\nDiffusion", fontsize=9)
            if i == len(models) - 1:
                ax.set_xlabel("Confusion", fontsize=9)
            ax.set_xlim(-0.03, 1.05); ax.set_ylim(-0.03, 1.05)
            ax.set_xticks([0, .5, 1]); ax.set_yticks([0, .5, 1]); ax.tick_params(labelsize=8)
            ax.grid(True, color="#e1e0d9", lw=0.6)
    h = [plt.Line2D([], [], marker="o", ls="", ms=9, color=col["real_aes"], label="Real AES"),
         plt.Line2D([], [], marker="o", ls="", ms=9, color=col["aes_variants"],
                    label="AES Matmul variants (1 first, 2 second, 3 third, 4 fourth)"),
         plt.Line2D([], [], marker="o", ls="", ms=9, color=col["matmul"], label="Matmul")]
    fig.legend(handles=h, loc="outside lower center", ncol=3, fontsize=9, frameon=False)
    save(fig, name)


def draw_variant_formats(num, sets, models):
    """Scatter slide figure for one variant: one panel per format; every model a letter (a, b, ...)."""
    col = CFG["colors"]
    letters = "abcdefghij"
    fig, axes = plt.subplots(2, 2, figsize=(12.5, 8.2), sharex=True, sharey=True, constrained_layout=True)
    for ax, (title, pts) in zip(axes.flat, sets):
        for k, m in enumerate(models):
            for group, label in (("real_aes", None), ("aes_variants", num), ("matmul", None)):
                c, d = val(pts, m["short"], group, label)
                if c is None or d is None:
                    continue
                ax.scatter(c, d, s=170, color=col[group], edgecolor="white", lw=0.8, zorder=3)
                ax.annotate(letters[k], (c, d), ha="center", va="center", fontsize=7, color="white",
                            fontweight="bold", zorder=4)
        ax.set_title(head(title), fontsize=11, fontweight="bold")
        ax.set_xlim(-0.03, 1.05); ax.set_ylim(-0.03, 1.05)
        ax.set_xticks([0, .25, .5, .75, 1]); ax.set_yticks([0, .25, .5, .75, 1])
        ax.grid(True, color="#e1e0d9", lw=0.6)
    for ax in axes[1]:
        ax.set_xlabel("Confusion score")
    for ax in axes[:, 0]:
        ax.set_ylabel("Diffusion score")
    h = [plt.Line2D([], [], marker="o", ls="", ms=9, color=col["real_aes"], label="Real AES"),
         plt.Line2D([], [], marker="o", ls="", ms=9, color=col["aes_variants"], label=VARIANT_NAME[num]),
         plt.Line2D([], [], marker="o", ls="", ms=9, color=col["matmul"], label="Matmul"), plt.Line2D([], [], ls="")]
    h += [plt.Line2D([], [], ls="", label=f"{letters[k]}  {m['short']}") for k, m in enumerate(models)]
    fig.legend(handles=h, loc="outside center right", fontsize=10, frameon=False, handletextpad=0.4)
    save(fig, f"slide_scatter_{VARIANT_NAME[num]}")


def draw_lollipop_format(fmt, pts, models):
    """Lollipop slide figure for one format: rows confusion / diffusion, columns the four AES Matmul variants."""
    col = CFG["colors"]
    fig, axes = plt.subplots(2, 4, figsize=(16, 2.6 + 0.62 * len(models)), sharex=True, sharey=True,
                             constrained_layout=True)
    ys = list(range(len(models)))[::-1]
    for c_i, num in enumerate(VARIANT_NAME):
        for r_i, field in enumerate(("Confusion", "Diffusion")):
            ax = axes[r_i, c_i]
            for y, m in zip(ys, models):
                for k, (g, lab) in enumerate((("real_aes", None), ("aes_variants", num), ("matmul", None))):
                    v = val(pts, m["short"], g, lab)[r_i]
                    if v is None:
                        continue
                    yy = y + (1 - k) * 0.25
                    ax.hlines(yy, 0, v, color=col[g], lw=2, zorder=2)
                    ax.scatter(v, yy, s=38, color=col[g], edgecolor="white", lw=0.6, zorder=3)
            if r_i == 0:
                ax.set_title(VARIANT_NAME[num], fontsize=11, fontweight="bold", loc="left")
            if r_i == 1:
                ax.set_xlabel("Score")
            ax.set_xlim(0, 1.05); ax.set_xticks([0, .5, 1]); ax.set_ylim(-0.6, len(models) - 0.4)
            ax.grid(axis="y", visible=False)
        axes[0, 0].set_yticks(ys, [m["short"] for m in models])
    for r_i, field in enumerate(("Confusion", "Diffusion")):
        axes[r_i, 0].annotate(field, (0, 1.0), xycoords="axes fraction", xytext=(-150, 12),
                              textcoords="offset points", fontsize=10, fontweight="bold")
    h = [plt.Line2D([], [], marker="o", ls="-", lw=2, ms=6, color=col[g], label=l) for g, l in
         (("real_aes", "Real AES"), ("aes_variants", "AES Matmul variant"), ("matmul", "Matmul"))]
    fig.legend(handles=h, loc="outside lower center", ncol=3, fontsize=9.5, frameon=False)
    save(fig, f"slide_lollipop_{fmt}")


def main():
    aes = aes_rows()
    mats = {m["label"]: matmul_rows(m) for m in CFG["models"]}
    sets = [(f, build(aes, mats, [f])) for f in SCATTER_FORMATS]          # no mean over formats anywhere
    models = CFG["models"]
    for m in models:
        draw_model(m, sets, "scatter_" + m["label"])
    families = {"claude": [m for m in models if m["label"].startswith("Claude")],
                "gemini": [m for m in models if m["label"].startswith("Gemini")],
                "kimi": [m for m in models if m["label"].startswith("Kimi")]}
    for fam, ms in families.items():
        draw_family(f"slide_scatter_{fam}", ms, sets)
    for num in VARIANT_NAME:
        draw_variant_formats(num, sets, models)
    for f, pts in sets:
        if f in FORMATS:
            draw_lollipop_format(f, pts, models)
    P(CFG["points_csv"]).parent.mkdir(parents=True, exist_ok=True)
    with open(P(CFG["points_csv"]), "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["format", "model", "group", "label", "confusion_mean", "diffusion_mean", "n_confusion", "n_diffusion"])
        for title, pts in sets:
            for r in pts:
                w.writerow([title, r[0], r[1], r[2]] + [None if x is None else round(x, 3) if isinstance(x, float) else x
                                                         for x in r[3:]])


if __name__ == "__main__":
    main()
