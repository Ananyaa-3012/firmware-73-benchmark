"""Pitch-deck figures, drawn from the real benchmark results (inputs are read-only).

Figures written to ../figures/:
  F8_ir_scatter_block.png                 confusion vs diffusion, run 1, block ciphers
  F9_ir_scatter_all.png                   confusion vs diffusion, run 1, block and non-block ciphers
  F15a_ir_variance_lollipop_block.png     run-to-run variance over 5 runs, block ciphers
  F15b_ir_variance_lollipop_nonblock.png  run-to-run variance over 5 runs, non-block ciphers
  F13_aes_ir_gap.png                      real AES vs AES look-alikes, confusion and diffusion
Also writes ../numbers.json: which models were used and why, plus the descriptive numbers quoted in the notes.

Settings (paths, model selection, colours) are in pitch_deck.yaml next to this file.

Run:
    "$RESEARCH_PIPELINE_ENV/bin/python" reports/f73-benchmark/pitch_deck/plotting/pitch_deck_figures.py
"""

from __future__ import annotations

import csv
import json
import re
import sqlite3
import statistics as st
from collections import defaultdict
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import yaml

HERE = Path(__file__).resolve().parent
CFG = yaml.safe_load((HERE / "pitch_deck.yaml").read_text())
OUT = (HERE / CFG["output_dir"]).resolve()
FIG = OUT / "figures"
S = CFG["style"]


# ---------------------------------------------------------------- helpers
def label(model):
    """'Gemini_Flash3.5_Lite' -> 'Gemini Flash 3.5 Lite'."""
    s = re.sub(r"(Flash|Pro|Lite)(\d)", r"\1 \2", model.replace("_", " "))
    return s.replace("NVIDIA ", "").replace("Gemma3", "Gemma 3").replace("Gemma4", "Gemma 4")


def auc(pos, neg):
    """Probability that a random positive outranks a random negative (ties count half)."""
    p, n = np.asarray(pos)[:, None], np.asarray(neg)[None, :]
    return float(((p > n).sum() + 0.5 * (p == n).sum()) / (p.size * n.size))


def style_axes(ax):
    ax.set_facecolor(S["surface"])
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
    for side in ("left", "bottom"):
        ax.spines[side].set_color(S["grid"])
    ax.tick_params(colors=S["text_secondary"], labelsize=10)
    ax.grid(axis="y", color=S["grid"], linewidth=0.8)
    ax.set_axisbelow(True)


def title(fig, text):
    fig.suptitle(text, x=0.01, ha="left", fontsize=13, color=S["text_primary"])


def caption(fig, text):
    """A plain description of what the figure shows, in place of a heading."""
    fig.suptitle(text, x=0.01, ha="left", fontsize=11, color=S["text_secondary"])


def save(fig, name, top=0.92):
    fig.tight_layout(rect=(0, 0, 1, top))
    fig.savefig(FIG / name, facecolor=S["surface"])
    plt.close(fig)


# ---------------------------------------------------------------- data
def load_benchmark(repeats=None):
    """{model: {program: [row for runs 1..repeats]}} for the configured IR variant, models with all programs
    on all of those runs only. repeats defaults to the configured 5; 1 gives every model with a complete run 1."""
    b = CFG["benchmark"]
    repeats = repeats or b["repeats"]
    cells = defaultdict(list)
    with open(CFG["sources"]["results_long"]) as f:
        for r in csv.DictReader(f):
            if r["variant"] != b["variant"] or r["algo"] in b["exclude_algos"] or int(r["run_num"]) > repeats:
                continue
            try:
                c, d = float(r["confusion_score"]), float(r["diffusion_score"])
            except ValueError:
                continue
            cells[(r["model_label"], r["algo"])].append(dict(
                run=int(r["run_num"]), c=c, d=d, block=r["main_type"] == "Block Cipher", cls=r["known_cipher_type"],
                kd=r["key_dependence"]))
    data = defaultdict(dict)
    for (model, algo), runs in cells.items():
        if len(runs) == repeats:
            data[model][algo] = sorted(runs, key=lambda r: r["run"])
    n_programs = max(len(p) for p in data.values())
    return {m: p for m, p in data.items() if len(p) == n_programs}   # full coverage only


def model_stats(programs):
    sel = CFG["model_selection"]
    run1 = [runs[0] for runs in programs.values()]
    blk = [r for r in run1 if r["block"]]
    non = [r for r in run1 if not r["block"]]
    sd = [max(st.stdev(r["c"] for r in runs), st.stdev(r["d"] for r in runs)) if len(runs) > 1 else 0.0
          for runs in programs.values()]
    c_range = {a: max(r["c"] for r in runs) - min(r["c"] for r in runs) for a, runs in programs.items()}
    corner = lambda r: r["c"] >= CFG["corner"] and r["d"] >= CFG["corner"]
    return dict(
        auc_run1=auc([r["c"] + r["d"] for r in blk], [r["c"] + r["d"] for r in non]),
        unstable_share=sum(v > sel["unstable_sd"] for v in sd) / len(sd),
        block_in_corner_share=sum(map(corner, blk)) / len(blk),
        nonblock_in_corner=sum(map(corner, non)),
        nonblock_in_corner_crypto=sum(corner(r) and r["cls"] in CFG["crypto_classes"] for r in non),
        block_steady_share=sum(c_range[a] <= 0.05 for a, runs in programs.items() if runs[0]["block"]) / len(blk),
    )


def family(model):
    for f in ("Claude", "Gemini", "Gemma", "GPT", "DeepSeek", "Kimi", "Qwen", "Nemotron"):
        if f.lower() in model.lower():
            return f
    return model


def select_models(data):
    """Scatter: full-coverage models that separate well on run 1.
    Variance: one model per family, the family's best run-1 separator, ordered steadiest first."""
    sel = CFG["model_selection"]
    stats = {m: model_stats(p) for m, p in data.items()}
    scatter = sorted((m for m in data if stats[m]["auc_run1"] >= sel["min_auc_run1"]),
                     key=lambda m: -stats[m]["auc_run1"])
    best = {}
    for m in data:
        f = family(m)
        if f not in best or stats[m]["auc_run1"] > stats[best[f]]["auc_run1"]:
            best[f] = m
    lollipop = sorted(best.values(), key=lambda m: stats[m]["unstable_share"])
    return scatter, lollipop, stats



# ---------------------------------------------------------------- figures
def plot_scatter_grid(data, models, block_only, filename, description, keyed_only=False):
    """One panel per model: confusion (x) vs diffusion (y) on run 1, one point per program.
    keyed_only: drop programs the model itself judged to have no key dependence (key_dependence NONE)."""
    cols = CFG["scatter"]["grid_cols"]
    rows = -(-len(models) // cols)
    fig, axes = plt.subplots(rows, cols, figsize=(2.9 * cols, 2.85 * rows), dpi=S["dpi"], squeeze=False)
    fig.patch.set_facecolor(S["surface"])
    groups = [("Block cipher", True, "o", S["block"], 4)] + ([] if block_only else [("Non-block", False, "s", S["nonblock"], 3)])
    for ax, m in zip(axes.flat, models):
        style_axes(ax)
        ax.grid(axis="x", color=S["grid"], linewidth=0.8)
        run1 = [runs[0] for runs in data[m].values()]
        if keyed_only:
            run1 = [r for r in run1 if r["kd"] not in ("NONE", "")]
        for name, is_block, marker, color, z in groups:   # block ciphers drawn on top
            pts = [r for r in run1 if r["block"] == is_block]
            ax.scatter([r["c"] for r in pts], [r["d"] for r in pts], marker=marker, s=26, color=color,
                       edgecolors=S["surface"], linewidths=1.2, alpha=0.9, zorder=z)
        ax.set_xlim(-0.03, 1.03)
        ax.set_ylim(-0.03, 1.03)
        ax.set_title(label(m), loc="left", fontsize=9.5, color=S["text_primary"], pad=3)
        ax.set_xticks([0, 0.5, 1])
        ax.set_yticks([0, 0.5, 1])
        ax.tick_params(labelsize=8)
        ax.set_xlabel("Confusion", color=S["text_secondary"], fontsize=8.5, labelpad=1)
        ax.set_ylabel("Diffusion", color=S["text_secondary"], fontsize=8.5, labelpad=1)
    for ax in axes.flat[len(models):]:
        ax.set_visible(False)
    handles = [plt.Line2D([], [], marker=mk, linestyle="", color=c, markersize=8, label=n) for n, _, mk, c, _ in groups]
    n = sum(1 for r in next(iter(data.values())).values() if block_only is False or r[0]["block"])
    h = fig.get_figheight()   # plain text, not a suptitle, so tight_layout doesn't reserve extra room for it
    fig.text(0.01, 1 - 0.08 / h, description.format(n=n), ha="left", va="top", fontsize=11, color=S["text_secondary"])
    fig.legend(handles=handles, loc="upper left", bbox_to_anchor=(0.0, 1 - 0.36 / h),
               frameon=False, ncol=len(handles), fontsize=9.5, handletextpad=0.2, columnspacing=1.2)
    fig.tight_layout(rect=(0, 0, 1, 1 - 0.62 / h), h_pad=0.6, w_pad=0.4)
    fig.savefig(FIG / filename, facecolor=S["surface"])
    plt.close(fig)


def plot_variance_lollipop(data, models, columns, filename, heading):
    """One row per model, one pair of stems per program: variance of the 5 confusion scores (up)
    and of the 5 diffusion scores (down). columns: [(is_block, column title or None), ...], side by side,
    all on the same y-axis so block and non-block can be compared directly."""
    groups = [(sorted((a for a, runs in data[models[0]].items() if runs[0]["block"] == blk), key=str.lower), name)
              for blk, name in columns]
    n_prog = sum(len(p) for p, _ in groups)
    fig, axes = plt.subplots(len(models), len(groups), figsize=(0.32 * n_prog + 2.2 * len(groups), 2.4 * len(models) + 1.8),
                             dpi=S["dpi"], squeeze=False, sharey=True,
                             gridspec_kw={"width_ratios": [len(p) for p, _ in groups]})
    fig.patch.set_facecolor(S["surface"])
    for i, m in enumerate(models):
        for j, (programs, name) in enumerate(groups):
            ax = axes[i][j]
            style_axes(ax)
            x = np.arange(len(programs))
            c_var = [st.variance(r["c"] for r in data[m][a]) for a in programs]
            d_var = [-st.variance(r["d"] for r in data[m][a]) for a in programs]
            ax.vlines(x - 0.12, 0, c_var, color=S["confusion"], linewidth=1.6)
            ax.vlines(x + 0.12, 0, d_var, color=S["diffusion"], linewidth=1.6)
            ax.plot(x - 0.12, c_var, "o", color=S["confusion"], markersize=5)
            ax.plot(x + 0.12, d_var, "D", color=S["diffusion"], markersize=4.5)
            ax.axhline(0, color=S["text_secondary"], linewidth=0.8)
            ax.set_yscale("symlog", linthresh=1e-3)   # variances run from 0 to ~0.2; log-like so small ones show
            ax.set_ylim(-0.3, 0.3)
            ticks = [-0.1, -0.01, -0.001, 0, 0.001, 0.01, 0.1]
            ax.set_yticks(ticks, [f"{abs(t):g}" for t in ticks])
            ax.minorticks_off()
            ax.set_xlim(-0.8, len(programs) - 0.2)
            ax.set_xticks(x, programs if i == len(models) - 1 else [""] * len(programs), rotation=90, fontsize=8)
            if j == 0:
                ax.set_title(label(m), loc="left", fontsize=10.5, color=S["text_primary"])
            if i == 0 and name:
                ax.text(0.5, 1.22, name, transform=ax.transAxes, ha="center", fontsize=11.5, color=S["text_primary"])
    handles = [plt.Line2D([], [], marker="o", color=S["confusion"], markersize=7, label="Confusion variance (up)"),
               plt.Line2D([], [], marker="D", color=S["diffusion"], markersize=6, label="Diffusion variance (down)")]
    fig.legend(handles=handles, loc="upper left", bbox_to_anchor=(0.0, 0.965), frameon=False, ncol=2, fontsize=10)
    title(fig, heading)
    save(fig, filename, top=0.94)


def load_aes():
    """{model: {variant: [(confusion, diffusion), ...]}} over stripped and unstripped LLVM IR, earlier API runs."""
    a = CFG["aes"]
    con = sqlite3.connect(f"file:{CFG['sources']['aes_db']}?mode=ro", uri=True)
    rows = con.execute("""select r.filename, ru.model_label, ru.variant, r.confusion_score, r.diffusion_score
                          from results r join runs ru on ru.id = r.run_id
                          where r.confusion_score is not null and r.diffusion_score is not null
                            and r.filename not like '%_old'""")
    out = defaultdict(lambda: defaultdict(list))
    for filename, model, variant, c, d in rows:
        base = re.sub(r"_(un)?stripped$", "", filename)
        if base in a["variants"] and variant in a["ir_variants"]:
            out[model][base].append((c, d))
    return out


def load_aes_cli():
    """Same shape as load_aes, from result files in the sandbox layout (Claude 5.5 CLI runs, Gemini AI Studio runs)."""
    a = CFG["aes"]
    out = defaultdict(lambda: defaultdict(list))
    for rs in a["result_sets"]:
        root = (HERE / rs["root"]).resolve()
        for model, variant in ((m, v) for m in rs["models"] for v in a["ir_variants"]):
            for path in sorted((root / variant / model).glob(f"{model}_r*.json")):
                for r in json.loads(path.read_text())["results"]:
                    if r["filename"] in a["variants"] and r["confusion_score"] is not None and r["diffusion_score"] is not None:
                        out[model.removesuffix("_CLI")][r["filename"]].append((r["confusion_score"], r["diffusion_score"]))
    return out


def aes_means(aes):
    """Per model: mean real-AES score and mean over all look-alike variants, for confusion (0) and diffusion (1)."""
    looks = [v for v in CFG["aes"]["variants"] if v != "AES_real"]
    mean = lambda pts, k: st.mean(p[k] for p in pts)
    return {m: {(k, kind): mean(v["AES_real"] if kind == "real" else [p for l in looks for p in v[l]], k)
                for k in (0, 1) for kind in ("real", "look")} for m, v in aes.items()}, len(looks)


def plot_aes_gap(groups, filename, heading):
    """Per model: mean score for real AES (circle) vs the look-alikes (triangle), confusion and diffusion.
    groups: [(group label, {model: {variant: [(c, d), ...]}}), ...], drawn top to bottom with a divider between."""
    rows, gap, n_looks = [], {}, 0
    for gname, aes in groups:
        g, n_looks = aes_means(aes)
        gap.update(g)
        if gname:
            rows.append(("group", gname))
        rows += [("model", m) for m in sorted(g, key=lambda m: g[m][(0, "look")] - g[m][(0, "real")])]
    fig, axes = plt.subplots(1, 2, figsize=(11, 0.62 * len(rows) + 1.6), dpi=S["dpi"], sharey=True)
    fig.patch.set_facecolor(S["surface"])
    y = np.arange(len(rows))[::-1]
    for ax, (layer, k) in zip(axes, [("Confusion", 0), ("Diffusion", 1)]):
        style_axes(ax)
        ax.grid(axis="y", visible=False)
        ax.grid(axis="x", color=S["grid"], linewidth=0.8)
        for yi, (kind, m) in zip(y, rows):
            if kind == "group":
                if yi != y[0]:
                    ax.axhline(yi + 0.5, color=S["text_secondary"], linewidth=0.6)
                if ax is axes[0]:
                    ax.text(0.36, yi, m, fontsize=9.5, color=S["text_secondary"], va="center", style="italic")
                continue
            lo, hi = gap[m][(k, "look")], gap[m][(k, "real")]
            ax.plot([lo, hi], [yi, yi], color=S["link"], linewidth=3, zorder=1)
            ax.plot(lo, yi, "^", color=S["confusion"], markersize=10, zorder=2)
            ax.plot(hi, yi, "o", color=S["block"], markersize=10, zorder=2)
            ax.text(lo, yi + 0.27, f"{lo:.2f}", ha="center", fontsize=9, color=S["text_primary"])
            if abs(hi - lo) >= 0.04:   # skip the second label when the two points overlap
                ax.text(hi, yi + 0.27, f"{hi:.2f}", ha="center", fontsize=9, color=S["text_primary"])
        ax.set_xlim(0.35, 1.02)
        ax.set_ylim(-0.6, len(rows) - 0.3)
        ax.set_title(layer, loc="left", fontsize=11, color=S["text_primary"])
        ax.set_xlabel(f"{layer} score on LLVM IR", color=S["text_secondary"], fontsize=9)
    axes[0].set_yticks([yi for yi, (kind, _) in zip(y, rows) if kind == "model"],
                       [label(m) for kind, m in rows if kind == "model"], fontsize=10)
    handles = [plt.Line2D([], [], marker="o", linestyle="", color=S["block"], markersize=9, label="Real AES"),
               plt.Line2D([], [], marker="^", linestyle="", color=S["confusion"], markersize=9,
                          label=f"AES look-alikes (mean of all {n_looks})")]
    fig.legend(handles=handles, loc="lower center", frameon=False, ncol=2, fontsize=9.5)
    title(fig, heading)
    fig.tight_layout(rect=(0, 0.06, 1, 0.94))
    fig.savefig(FIG / filename, facecolor=S["surface"])
    plt.close(fig)
    return {label(m): {f"{kind}_{'cd'[k]}": round(v, 2) for (k, kind), v in gap[m].items()} for m in gap}


# ---------------------------------------------------------------- main
def main():
    FIG.mkdir(parents=True, exist_ok=True)
    data = load_benchmark()
    chosen, steadiest, stats = select_models(data)
    run1 = load_benchmark(repeats=1)   # a scatter needs run 1 only
    if CFG["scatter"]["models"]:
        missing = [m for m in CFG["scatter"]["models"] if m not in run1]
        assert not missing, f"no complete run 1 for {missing}"
        chosen = CFG["scatter"]["models"]

    plot_scatter_grid(run1, chosen, True, "F8_ir_scatter_block.png",
                      "Confusion and diffusion scores of block cipher algorithms")
    plot_scatter_grid(run1, chosen, False, "F9_ir_scatter_all.png",
                      "Confusion and diffusion scores of all algorithms")
    plot_scatter_grid(run1, chosen, False, "F9k_ir_scatter_keyed.png",
                      "Confusion and diffusion scores of algorithms the model judged key-dependent",
                      keyed_only=True)
    plot_variance_lollipop(data, steadiest, [(True, None)], "F15a_ir_variance_lollipop_block.png",
                           "Run-to-run variance, block ciphers")
    plot_variance_lollipop(data, steadiest, [(False, None)], "F15b_ir_variance_lollipop_nonblock.png",
                           "Run-to-run variance, non-block ciphers")
    plot_variance_lollipop(data, steadiest, [(True, "Block ciphers"), (False, "Non-block ciphers")],
                           "F15_ir_variance_lollipop.png", "Run-to-run variance, block and non-block ciphers")
    g = CFG["aes"]["groups"]
    if CFG["aes"]["merge_groups"]:
        groups = [("", {m: v for m, v in {**load_aes(), **load_aes_cli()}.items()
                        if m not in CFG["aes"]["exclude_models"]})]
    else:
        groups = [(g["earlier"], load_aes()), (g["latest"], load_aes_cli())]
    aes_numbers = plot_aes_gap(groups, "F13_aes_ir_gap.png", "Real AES vs AES look-alikes")

    numbers = {
        "variant": CFG["benchmark"]["variant"],
        "excluded_programs": CFG["benchmark"]["exclude_algos"],
        "full_coverage_models": sorted(label(m) for m in data),
        "selection_rule": CFG["model_selection"],
        "scatter_models": [label(m) for m in chosen],
        "lollipop_models": [label(m) for m in steadiest],
        "per_model": {label(m): {k: round(v, 2) for k, v in stats[m].items()} for m in data},
        "aes_ir": aes_numbers,
    }
    (OUT / "numbers.json").write_text(json.dumps(numbers, indent=2))
    print(f"wrote 5 figures to {FIG} and {OUT / 'numbers.json'}")


if __name__ == "__main__":
    main()
