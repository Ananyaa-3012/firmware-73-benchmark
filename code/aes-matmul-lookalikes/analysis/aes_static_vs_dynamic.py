"""Figures for the AES Matmul report: the measured avalanche of each program and the LLM (static) scores.

Reads <out_dir>/dynamic_results.json (code/aes-matmul-lookalikes/dynamic/aes_dynamic_measure.py) and the LLM result files listed in
code/aes-matmul-lookalikes/config/aes_dynamic.yaml (AES_first/second/third from the macro-fixed runs, via `rename` and `dynamic_for`),
then writes <out_dir>/combined.csv and the report figures into <report_dir>/figures/*.pdf|png.
Each model is compared with its own real-AES score; the measurement is shown on its own (fig3).

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/analysis/aes_static_vs_dynamic.py
"""

from __future__ import annotations

import csv
import json
import sqlite3
import statistics as st
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402
import yaml  # noqa: E402

ROOT = Path(__file__).resolve().parents[3]
CFG = yaml.safe_load((ROOT / "code/aes-matmul-lookalikes/config/aes_dynamic.yaml").read_text())
OUT = ROOT / CFG["out_dir"]
REP = ROOT / CFG["report_dir"]
FIG = REP / "figures"

PROGS = ["AES_real", "AES_first", "AES_second", "AES_third", "AES_fourth"]
CONFIGS = ["AES_real", "AES_first", "AES_second", "AES_third_m1", "AES_third_m0", "AES_fourth"]
CONFIG_LABEL = {"AES_real": "real", "AES_first": "first", "AES_second": "second", "AES_third_m1": "third (mode 1)",
                "AES_third_m0": "third (mode 0)", "AES_fourth": "fourth"}
IR, ASM = ["unstripped-ir", "stripped-ir"], ["unstripped-asm", "stripped-asm"]
MODELS = CFG["models"]

# default palette (dataviz reference instance): ink, grid
INK, INK2, MUTED, GRID, AXIS = "#0b0b0b", "#52514e", "#898781", "#e1e0d9", "#c3c2b7"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": AXIS, "axes.labelcolor": INK2, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.spines.top": False, "axes.spines.right": False,
                     "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6, "axes.axisbelow": True,
                     "legend.frameon": False, "savefig.bbox": "tight", "font.family": "DejaVu Sans"})


# ---------------------------------------------------------------- data
def load_llm():
    rows = []
    for src in CFG["llm_results"]:
        root = Path(src["path"]) if Path(src["path"]).is_absolute() else ROOT / src["path"]
        for f in sorted(p for p in root.rglob("*_r*.json") if p.stem.startswith(p.parent.name + "_r")):
            d = json.loads(f.read_text())
            for r in d["results"]:
                if "programs" in src and r["filename"] not in src["programs"]:
                    continue
                rows.append({"model": d["model_label"], "variant": d["variant"], "run": d["run_num"],
                             "program": CFG["rename"].get(r["filename"], r["filename"]),
                             "confusion": float(r["confusion_score"]),
                             "diffusion": float(r["diffusion_score"]), "key_dependence": r.get("key_dependence")})
    return rows


def dyn_refs(dyn):
    ref = {}
    for c in CONFIGS:
        p, k = dyn["programs"][CFG["dynamic_for"][c]]["plaintext"], dyn["programs"][CFG["dynamic_for"][c]]["key"]
        ref[c] = {"diffusion_ref": min(1.0, 2 * p["avalanche"]), "confusion_ref": min(1.0, 2 * k["avalanche"]),
                  "pt_avalanche": p["avalanche"], "key_avalanche": k["avalanche"],
                  "pt_no_change": p["no_change_rate"], "key_no_change": k["no_change_rate"],
                  "pt_deps": p["dependency_completeness"], "key_deps": k["dependency_completeness"]}
    return ref


def cell_mean(rows, model, variants, program, field):
    xs = [r[field] for r in rows if r["model"] == model and r["variant"] in variants and r["program"] == program]
    return st.mean(xs) if xs else None


def configs_for(program):
    return ["AES_third_m1", "AES_third_m0"] if program == "AES_third" else [program]


# ---------------------------------------------------------------- figures
def save(fig, name):
    FIG.mkdir(parents=True, exist_ok=True)
    fig.savefig(FIG / f"{name}.pdf")
    fig.savefig(FIG / f"{name}.png", dpi=200)
    plt.close(fig)


def fig_dynamic_summary(ref):
    """One row per program: share of the 128 output bits that change when one plaintext bit (circle) or one key bit
    (square) is flipped. A dotted guide runs from each program's name across its row; every point carries its value."""
    fig, ax = plt.subplots(figsize=(7.2, 3.0), constrained_layout=True)
    y = np.arange(len(CONFIGS))[::-1]
    for yi, c in zip(y, CONFIGS):
        ax.plot([-0.03, 0.62], [yi, yi], color=AXIS, lw=0.8, ls=":", zorder=1)          # guide line for the row
        for v, dy, mk, col in ((ref[c]["pt_avalanche"], 0.13, "o", "#2a78d6"),
                               (ref[c]["key_avalanche"], -0.13, "s", "#eb6834")):
            ax.scatter(v, yi + dy, s=46, marker=mk, color=col, edgecolor="#fcfcfb", lw=1.5, zorder=3)
            ax.annotate(f"{v:.2f}", (v, yi + dy), textcoords="offset points", xytext=(7, -3), fontsize=7.5,
                        color=INK2)
    ax.axvline(0.5, color=MUTED, lw=1, ls="--", zorder=1)
    ax.text(0.505, len(CONFIGS) - 0.55, "real AES = 0.50", color=MUTED, fontsize=7.5, ha="left")
    ax.set_yticks(y, [CONFIG_LABEL[c] for c in CONFIGS])
    ax.set_xlim(-0.03, 0.62); ax.set_ylim(-0.6, len(CONFIGS) - 0.3)
    ax.set_xlabel("share of the 128 output bits that change when ONE input bit is flipped")
    ax.grid(axis="y", visible=False)
    ax.scatter([], [], s=46, marker="o", color="#2a78d6", label="flip one plaintext bit")
    ax.scatter([], [], s=46, marker="s", color="#eb6834", label="flip one key bit")
    fig.legend(loc="outside lower center", ncol=2, fontsize=8)
    save(fig, "fig3_dynamic_summary")


def fig_dumbbell(rows, fields, name, models=None, forms=IR):
    """Pitch-deck style (F13): per model, real AES (circle) vs one variant (triangle), one panel per variant, mean over
    `forms` (default: stripped and unstripped IR). One row of panels per (field, x label) in `fields`."""
    models = models or MODELS
    looks = ["AES_first", "AES_second", "AES_third", "AES_fourth"]
    BLUE, ORANGE, LINE = "#2a78d6", "#eb6834", "#86b6ef"
    labels = [m["short"] for m in models]
    ys = np.arange(len(labels))[::-1]
    h = 0.42 * len(labels) + 1.2
    fig, axes = plt.subplots(len(fields), 4, figsize=(10.5, h * len(fields)), sharey=True, constrained_layout=True,
                             squeeze=False)
    for r_i, (field, xlabel) in enumerate(fields):
        for ax, p in zip(axes[r_i], looks):
            for y, m in zip(ys, models):
                real = cell_mean(rows, m["label"], forms, "AES_real", field)
                val = cell_mean(rows, m["label"], forms, p, field)
                if val is None:
                    continue
                if real is None:          # no real-AES score in these forms yet: show the variant alone
                    ax.scatter(val, y, marker="^", s=70, color=ORANGE, zorder=3, edgecolor="#fcfcfb", lw=1)
                    ax.annotate(f"{val:.2f}", (val, y), textcoords="offset points", xytext=(0, 7), ha="center",
                                fontsize=7, color=INK)
                    continue
                ax.plot([val, real], [y, y], color=LINE, lw=3, zorder=1, solid_capstyle="round")
                ax.scatter(real, y, marker="o", s=60, color=BLUE, zorder=3, edgecolor="#fcfcfb", lw=1,
                           label="Real AES" if (r_i == 0 and ax is axes[0, 0] and y == ys[0]) else None)
                ax.scatter(val, y, marker="^", s=70, color=ORANGE, zorder=3, edgecolor="#fcfcfb", lw=1,
                           label="Variant" if (r_i == 0 and ax is axes[0, 0] and y == ys[0]) else None)
                ax.annotate(f"{val:.2f}", (val, y), textcoords="offset points", xytext=(0, 7), ha="center",
                            fontsize=7, color=INK)
            ax.set_xlim(-0.05, 1.08); ax.set_xticks([0, 0.25, 0.5, 0.75, 1.0])
            ax.set_title(f"real vs {p.replace('AES_', '')}", fontsize=9.5, color=INK, loc="left")
            ax.grid(axis="y", visible=False); ax.set_xlabel(xlabel, fontsize=8)
            ax.set_ylim(-0.6, len(labels) - 0.3)
        axes[r_i, 0].set_yticks(ys, labels, fontsize=8)
    h_, l_ = axes[0, 0].get_legend_handles_labels()
    fig.legend(h_, l_, loc="outside lower center", ncol=2, fontsize=8)
    save(fig, name)


def fig_slide_real_vs_second(rows, name="slide_real_vs_second"):
    """Slide version of fig4: per model, real AES (circle) vs AES_second (triangle, labelled "Fake AES"), confusion
    and diffusion side by side, mean over stripped and unstripped IR. AES_second = AES_first + real AES code that
    main never calls."""
    BLUE, ORANGE, LINE = "#2a78d6", "#eb6834", "#86b6ef"
    ys = np.arange(len(MODELS))[::-1]
    fig, axes = plt.subplots(1, 2, figsize=(6.4, 2.4), sharey=True, constrained_layout=True)
    for ax, field in zip(axes, ("confusion", "diffusion")):
        for y, m in zip(ys, MODELS):
            real = cell_mean(rows, m["label"], IR, "AES_real", field)
            sec = cell_mean(rows, m["label"], IR, "AES_second", field)
            ax.plot([sec, real], [y, y], color=LINE, lw=3, zorder=1, solid_capstyle="round")
            ax.scatter(real, y, marker="o", s=50, color=BLUE, zorder=3, edgecolor="#fcfcfb", lw=1,
                       label="Real AES" if (y == ys[0] and field == "confusion") else None)
            ax.scatter(sec, y, marker="^", s=60, color=ORANGE, zorder=4, edgecolor="#fcfcfb", lw=1,
                       label="Fake AES" if (y == ys[0] and field == "confusion") else None)
            ax.annotate(f"{sec:.2f}", (sec, y), textcoords="offset points", xytext=(-8, -3), ha="right",
                        fontsize=6.5, color=INK)
            ax.annotate(f"{real:.2f}", (real, y), textcoords="offset points", xytext=(8, -3), ha="left",
                        fontsize=6.5, color=BLUE)
        ax.set_xlim(0.35, 1.12); ax.set_ylim(-0.6, len(MODELS) - 0.4)
        ax.set_xticks([0.4, 0.6, 0.8, 1.0])
        ax.set_title(field.capitalize(), fontsize=9, color=INK, loc="left")
        ax.set_xlabel(f"{field.capitalize()} score (LLVM IR)", fontsize=7.5); ax.tick_params(axis="x", labelsize=7)
        ax.grid(axis="y", visible=False)
    axes[0].set_yticks(ys, [m["short"] for m in MODELS], fontsize=7.5)
    fig.legend(loc="outside lower center", ncol=2, fontsize=7.5)
    save(fig, name)


VARIANT_NOTE = {"AES_first": "no AES operations", "AES_second": "first + real AES code that is never called",
                "AES_third": "flag 1: real AES / flag 0: like first", "AES_fourth": "AES control flow, S-box only on the key"}


def fig_slide_variants_grid(rows, forms, fmt_label, name, models, earlier=()):
    """Slide grid: rows confusion / diffusion, one column per variant. Per model, real AES (circle) vs the variant
    (triangle), mean over `forms`. Models in `earlier` (the earlier experiment) sit above a dashed line."""
    BLUE, ORANGE, LINE = "#2a78d6", "#eb6834", "#86b6ef"
    looks = ["AES_first", "AES_second", "AES_third", "AES_fourth"]
    ys = np.arange(len(models))[::-1]
    n_early = sum(m["label"] in earlier for m in models)
    fig, axes = plt.subplots(2, 4, figsize=(12.5, 1.5 + 0.3 * len(models) * 2), sharey=True, sharex=True,
                             constrained_layout=True)
    for r_i, field in enumerate(("confusion", "diffusion")):
        for c_i, p in enumerate(looks):
            ax = axes[r_i, c_i]
            for y, m in zip(ys, models):
                real = cell_mean(rows, m["label"], forms, "AES_real", field)
                val = cell_mean(rows, m["label"], forms, p, field)
                if real is None or val is None:
                    continue
                ax.plot([val, real], [y, y], color=LINE, lw=3, zorder=1, solid_capstyle="round")
                ax.scatter(real, y, marker="o", s=42, color=BLUE, zorder=3, edgecolor="#fcfcfb", lw=1,
                           label="Real AES" if (r_i == 0 and c_i == 0 and y == ys[0]) else None)
                ax.scatter(val, y, marker="^", s=50, color=ORANGE, zorder=4, edgecolor="#fcfcfb", lw=1,
                           label="Variant" if (r_i == 0 and c_i == 0 and y == ys[0]) else None)
                ax.annotate(f"{val:.2f}", (val, y), textcoords="offset points", xytext=(-7, -3), ha="right",
                            fontsize=7, color=INK)
            ax.set_xlim(0.0, 1.1); ax.set_xticks([0, 0.25, 0.5, 0.75, 1.0]); ax.tick_params(axis="x", labelsize=7.5)
            ax.set_ylim(-0.6, len(models) - 0.4); ax.grid(axis="y", visible=False)
            if r_i == 0:
                ax.set_title(f"{p}\n{VARIANT_NOTE[p]}", fontsize=8.5, loc="left", color=INK)
            ax.set_xlabel(f"{field.capitalize()} score ({fmt_label})", fontsize=8)
        axes[r_i, 0].set_ylabel(field.capitalize(), fontsize=10, color=INK)
        axes[r_i, 0].set_yticks(ys, [m["short"] for m in models], fontsize=7.5)
    h, l = axes[0, 0].get_legend_handles_labels()
    fig.legend(h, l, loc="outside lower center", ncol=2, fontsize=8.5)
    save(fig, name)


def slides_main():
    rows = load_llm() + load_recap()
    known = {m["label"]: m for m in MODELS + CFG["recap"]["models"]}
    for fmt, forms, label in (("ir", IR, "LLVM IR"), ("asm", ASM, "assembly")):
        fig_slide_variants_grid(rows, forms, label, f"slide_grid_{fmt}",
                                [known[k] for k in CFG["slide_grids"][fmt]],
                                earlier={m["label"] for m in CFG["recap"]["models"]})
    print("wrote slide_grid_ir and slide_grid_asm")


def load_recap():
    """Earlier AES experiment (config `recap`): IR scores per model from the Firmware_AES_Matmul database, in the same
    row format as load_llm (its filenames are <program>_<stripped|unstripped>)."""
    rc = CFG["recap"]
    con = sqlite3.connect(f"file:{rc['db']}?mode=ro", uri=True)
    q = ("SELECT r.model_label, r.variant, r.run_num, s.filename, s.confusion_score, s.diffusion_score "
         "FROM results s JOIN runs r ON r.id = s.run_id WHERE r.experiment_id = ? AND r.variant IN (?, ?)")
    return [{"model": m, "variant": v, "run": n, "program": f.rsplit("_", 1)[0], "confusion": cs, "diffusion": ds}
            for m, v, n, f, cs, ds in con.execute(q, (rc["experiment_id"], *IR)) if cs is not None and ds is not None]


def fig_pair(rows, form_a, form_b, label_a, label_b, name, models=None):
    """Two code forms side by side: each model's score on form_a (filled circle) and form_b (hollow diamond), joined
    by a line. Top row confusion, bottom row diffusion; one column per program. A long line = the form changed the
    score (moves of 0.15 or more are labelled)."""
    models = models or MODELS
    fig, axes = plt.subplots(2, len(PROGS), figsize=(10.5, 1.2 + 0.42 * len(models) * 2), sharey=True, sharex=True,
                             constrained_layout=True)
    ys = np.arange(len(models))[::-1]
    for r_i, field in enumerate(["confusion", "diffusion"]):
        for c_i, p in enumerate(PROGS):
            ax = axes[r_i, c_i]
            for y, m in zip(ys, models):
                u = cell_mean(rows, m["label"], [form_a], p, field)
                v = cell_mean(rows, m["label"], [form_b], p, field)
                if u is None or v is None:
                    continue
                ax.plot([u, v], [y, y], color=m["color"], lw=2.2, alpha=0.6, zorder=1, solid_capstyle="round")
                ax.scatter(u, y, s=40, marker="o", color=m["color"], edgecolor="#fcfcfb", lw=1, zorder=3,
                           label=label_a if (r_i == 0 and c_i == 0 and y == ys[0]) else None)
                ax.scatter(v, y, s=40, marker="D", facecolor="#fcfcfb", edgecolor=m["color"], lw=1.6, zorder=3,
                           label=label_b if (r_i == 0 and c_i == 0 and y == ys[0]) else None)
                if abs(u - v) >= 0.15:
                    ax.annotate(f"{u:.2f}->{v:.2f}", ((u + v) / 2, y), textcoords="offset points", xytext=(0, 6),
                                ha="center", fontsize=6.5, color=INK)
            ax.set_xlim(-0.05, 1.08); ax.set_xticks([0, 0.5, 1]); ax.grid(axis="y", visible=False)
            ax.set_ylim(-0.6, len(models) - 0.4)
            if r_i == 0:
                ax.set_title(p.replace("AES_", ""), fontsize=9.5, color=INK)
        axes[r_i, 0].set_ylabel(field, fontsize=9)
        axes[r_i, 0].set_yticks(ys, [m["short"] for m in models])
        axes[r_i, 0].tick_params(axis="y", labelsize=8)
    for ax in axes[1]:
        ax.set_xlabel("score", fontsize=8)
    h, l = axes[0, 0].get_legend_handles_labels()
    fig.legend(h, l, loc="outside lower center", ncol=2, fontsize=8)
    save(fig, name)


# ---------------------------------------------------------------- main
def main():
    dyn = json.loads((OUT / "dynamic_results.json").read_text())
    rows = load_llm()
    ref = dyn_refs(dyn)

    with open(OUT / "combined.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["model", "variant", "run", "program", "confusion", "diffusion", "key_dependence", "dyn_config",
                    "pt_avalanche", "key_avalanche", "pt_no_change", "key_no_change"])
        for r in rows:
            for c in configs_for(r["program"]):
                d = ref[c]
                w.writerow([r["model"], r["variant"], r["run"], r["program"], r["confusion"], r["diffusion"],
                            r["key_dependence"], CFG["dynamic_for"][c], f"{d['pt_avalanche']:.4f}",
                            f"{d['key_avalanche']:.4f}", f"{d['pt_no_change']:.4f}", f"{d['key_no_change']:.4f}"])

    asm_models = [m for m in MODELS if any(r["model"] == m["label"] and r["variant"] in ASM for r in rows)]
    fig_dynamic_summary(ref)
    fig_dumbbell(load_recap(), [("confusion", "Confusion score (IR)"), ("diffusion", "Diffusion score (IR)")],
                 "fig0_recap_real_vs_variants", CFG["recap"]["models"])
    # results per code format: IR and assembly (models with assembly runs)
    fig_dumbbell(rows, [("confusion", "Confusion score (IR)"), ("diffusion", "Diffusion score (IR)")],
                 "fig4_ir_real_vs_variants")
    fig_dumbbell(rows, [("confusion", "Confusion score (assembly)"), ("diffusion", "Diffusion score (assembly)")],
                 "fig6_asm_real_vs_variants", asm_models, ASM)
    # stripping, within one format
    fig_pair(rows, "unstripped-ir", "stripped-ir", "unstripped IR", "stripped IR", "fig5_ir_stripped_vs_unstripped")
    fig_pair(rows, "unstripped-asm", "stripped-asm", "unstripped assembly", "stripped assembly",
             "fig7_asm_stripped_vs_unstripped", asm_models)
    # format change, at one stripping level
    fig_pair(rows, "stripped-ir", "stripped-asm", "stripped IR", "stripped assembly", "fig8_stripped_ir_vs_asm", asm_models)
    fig_pair(rows, "unstripped-ir", "unstripped-asm", "unstripped IR", "unstripped assembly",
             "fig9_unstripped_ir_vs_asm", asm_models)

    print(f"LLM rows {len(rows)}; wrote {OUT.relative_to(ROOT)}/combined.csv and 8 figures")
    for field in ("confusion", "diffusion"):
        print(f"\n{field}: IR mean (unstripped / stripped), asm mean (unstripped / stripped)")
        for m in MODELS:
            cells = []
            for p in PROGS:
                u, s_ = (cell_mean(rows, m["label"], [v], p, field) for v in IR)
                a = [cell_mean(rows, m["label"], [v], p, field) for v in ASM]
                cells.append(f"{p[4:]:6s} {u:.2f}/{s_:.2f}" + (f" asm {a[0]:.2f}/{a[1]:.2f}" if a[0] is not None else ""))
            print(f"  {m['short']:22s} " + " | ".join(cells))


if __name__ == "__main__":
    import sys
    slides_main() if "--slides" in sys.argv else main()
