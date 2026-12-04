"""Figures for the textbook, from reports/f73-benchmark/f73_textbook/data (written by collect.py).

- one confusion-vs-diffusion scatter per (model, variant, generation): program run-means, coloured by class,
  SD whiskers when the unit has 2+ runs; n programs and runs in the title
- timeline: per model, first-to-last call per generation (from units.json)
Writes PDFs into <overleaf>/figures/. Run with the 'firmware' env:  python code/f73-benchmark/textbook/figures.py
"""
import json
from datetime import datetime
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import pandas as pd  # noqa: E402
import yaml  # noqa: E402

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
RC, FC = ALL["report"], ALL["figures"]
DATA = Path(RC["out_data"])
FIG = Path(RC["overleaf_dir"]) / "figures"


def slug(*parts):
    return "__".join(p.replace(".", "_") for p in parts)


def scatter(model, var, gen, units_dir):
    fc, fd = units_dir / f"{model}__{var}__{gen}__confusion.csv", units_dir / f"{model}__{var}__{gen}__diffusion.csv"
    if not (fc.exists() and fd.exists()):
        return None
    c, d = pd.read_csv(fc), pd.read_csv(fd)
    m = c.merge(d, on=["algo", "cls"], suffixes=("_c", "_d"))
    if m.empty:
        return None
    fig, ax = plt.subplots(figsize=tuple(FC["scatter_size"]))
    for cls in RC["class_order"]:
        s = m[m.cls == cls]
        if s.empty:
            continue
        ax.errorbar(s["mean_c"], s["mean_d"], xerr=s["std_c"].fillna(0), yerr=s["std_d"].fillna(0), fmt="o",
                    ms=FC["marker_size"], color=FC["class_colors"][cls], ecolor=FC["class_colors"][cls],
                    elinewidth=0.6, alpha=0.85, label=f"{cls} ({len(s)})", capsize=0)
    ax.set_xlim(-0.03, 1.03)
    ax.set_ylim(-0.03, 1.03)
    ax.set_xlabel("confusion (mean over runs)")
    ax.set_ylabel("diffusion (mean over runs)")
    runs = int(max(m["count_c"].max(), m["count_d"].max()))
    ax.set_title(f"{len(m)} programs, up to {runs} run(s)", fontsize=8)
    ax.grid(alpha=0.25, lw=0.5)
    ax.legend(fontsize=6, loc="lower right", frameon=False)
    fig.tight_layout()
    name = slug("sc", model, var, gen) + ".pdf"
    fig.savefig(FIG / name)
    plt.close(fig)
    return name


def timeline(units, labels):
    rows = []
    for u in units:
        for L in u["layers"].values():
            if L.get("first_call") and L.get("last_call"):
                rows.append((u["model"], u["gen"], L["first_call"], L["last_call"]))
    df = pd.DataFrame(rows, columns=["model", "gen", "a", "b"])
    df["a"] = pd.to_datetime(df["a"], errors="coerce", format="mixed")
    df["b"] = pd.to_datetime(df["b"], errors="coerce", format="mixed")
    df = df.dropna(subset=["a", "b"])
    g = df.groupby(["model", "gen"]).agg(a=("a", "min"), b=("b", "max")).reset_index()
    order = g.groupby("model")["a"].min().sort_values().index.tolist()
    fig, ax = plt.subplots(figsize=(FC["timeline_width"], 0.22 * len(order) + 1.2))
    for i, mk in enumerate(order):
        for _, r in g[g.model == mk].iterrows():
            ax.plot([r.a, r.b + pd.Timedelta(hours=12)], [i, i], lw=5, solid_capstyle="butt",
                    color=FC["gen_colors"][r.gen], alpha=0.9)
    ax.set_yticks(range(len(order)))
    ax.set_yticklabels([labels.get(m, m).replace("_", " ") for m in order], fontsize=6)
    ax.invert_yaxis()
    for gen, col in FC["gen_colors"].items():
        ax.plot([], [], lw=5, color=col, label=RC["gen_labels"][gen])
    ax.legend(fontsize=6, ncol=5, loc="upper center", bbox_to_anchor=(0.5, 1.06), frameon=False)
    ax.grid(axis="x", alpha=0.3, lw=0.5)
    ax.tick_params(axis="x", labelsize=7)
    fig.autofmt_xdate()
    fig.tight_layout()
    fig.savefig(FIG / "timeline_models.pdf")
    plt.close(fig)


def main():
    FIG.mkdir(parents=True, exist_ok=True)
    units = json.loads((DATA / "units.json").read_text())
    models = json.loads((DATA / "models.json").read_text())
    labels = {m["key"]: m["label"] for m in models}
    made = {}
    for u in units:
        n = scatter(u["model"], u["variant"], u["gen"], DATA / "units")
        if n:
            made[f"{u['model']}|{u['variant']}|{u['gen']}"] = n
    (DATA / "figures.json").write_text(json.dumps(made, indent=1))
    timeline(units, labels)
    print(f"[figures] {len(made)} scatters + timeline")


if __name__ == "__main__":
    main()
