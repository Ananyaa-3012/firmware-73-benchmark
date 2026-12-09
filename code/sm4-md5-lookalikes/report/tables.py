"""Score tables for the SM4-MD5 write-up (detailed doc, summary, deck), read straight from the run folders.

Retry folders merge by model name (same as analysis/scatterplots.ipynb). Writes:
  <out>/data/scores_long.csv          one row per (model, run, program, view) with confusion + diffusion
  <out>/tables/*.tex                  LaTeX tabular bodies included by the .tex documents
  <out>/data/headline.json            the headline numbers quoted in the text
Usage: python tables.py <overleaf_dir>
"""
import glob, json, re, sys
from pathlib import Path
import numpy as np
import pandas as pd
import yaml

ROOT = Path(__file__).resolve().parents[3]
CFG = yaml.safe_load(open(ROOT / "code/sm4-md5-lookalikes/config/sm4_md5.yaml"))
RUNS = ROOT / "experiments/sm4-md5-lookalikes/runs"
OUT = Path(sys.argv[1])
EXCLUDE = {"Gemma4_26B", "Gemma4_31B"}
PROGS = ["SM4_real_O3", "SM4_first_O3", "SM4_second_O3", "SM4_third_O3", "SM4_fourth_O3"]
VIEWS = {"ir_unstripped": "IR unstripped", "ir_stripped": "IR stripped",
         "asm_unstripped": "ASM unstripped", "asm_stripped": "ASM stripped"}
MODELS = [m["label"] for m in CFG["models"] if m["label"] not in EXCLUDE]
FAMILY = {m["label"]: m["family"] for m in CFG["models"]}
WEAK = re.compile(r"instead of xor|no s-?box|modified|sm4-like|affine|degenerate s-?box", re.I)


def tex(s):
    return str(s).replace("_", r"\_").replace("%", r"\%")


def short(p):
    return p.replace("_O3", "")


def score(text, key):
    m = re.search(rf'"{key}"\s*:\s*"?([0-9]*\.?[0-9]+)', text or "")
    return float(m.group(1)) if m else np.nan


rows = []
for f in glob.glob(str(RUNS / "*/artifacts/calls/*/run*/*.json")):
    d = json.load(open(f))
    if d["status"] != "ok" or d["model"] in EXCLUDE:
        continue
    txt = (d.get("text") or "") + "\n" + (d.get("reasoning") or "")
    rows.append(dict(model=d["model"], run=int(d["run"]), program=d["program"], view=d["view"], layer=d["layer"],
                     score=score(d["text"], f"{d['layer']}_score"),
                     md5=bool(re.search(r"md5", txt, re.I)), weak=bool(WEAK.search(txt)),
                     md5_final=bool(re.search(r"md5", d.get("text") or "", re.I))))
long = pd.DataFrame(rows)
long = long[long.score.between(0, 1)]
df = (long.pivot_table(index=["model", "run", "program", "view"], columns="layer", values="score")
      .dropna().reset_index())
df["family"] = df.model.map(FAMILY)
(OUT / "data").mkdir(parents=True, exist_ok=True)
(OUT / "tables").mkdir(parents=True, exist_ok=True)
df.to_csv(OUT / "data/scores_long.csv", index=False)
models = [m for m in MODELS if m in set(df.model)]


def ms(g, c):
    if g.empty:
        return "--"
    return f"{g[c].mean():.2f}" + (f"\\,$\\pm$\\,{g[c].std():.2f}" if len(g) > 1 else "")


# 1) per view x variant: every model, mean +- sd over runs
for v in VIEWS:
    for p in PROGS:
        lines = []
        for m in models:
            g = df[(df.model == m) & (df.program == p) & (df.view == v)]
            lines.append(f"{tex(m)} & {len(g)} & {ms(g, 'confusion')} & {ms(g, 'diffusion')} \\\\")
        g = df[(df.program == p) & (df.view == v)]
        lines += ["\\midrule", f"\\textbf{{All models}} & {len(g)} & {ms(g, 'confusion')} & {ms(g, 'diffusion')} \\\\"]
        (OUT / f"tables/{v}__{short(p)}.tex").write_text("\n".join(lines) + "\n")

# 2) variant x view means (confusion / diffusion)
for c in ("confusion", "diffusion"):
    lines = []
    for p in PROGS:
        cells = [f"{df[(df.program == p) & (df.view == v)][c].mean():.3f}" for v in VIEWS]
        lines.append(f"{tex(short(p))} & " + " & ".join(cells) + f" & {df[df.program == p][c].mean():.3f} \\\\")
    (OUT / f"tables/variant_by_view__{c}.tex").write_text("\n".join(lines) + "\n")

# 3) per model: gap of each look-alike to the model's own SM4_real (mean over runs and views), + run sd
base = df[df.program == "SM4_real_O3"].set_index(["model", "run", "view"])[["confusion", "diffusion"]]
la = df[df.program != "SM4_real_O3"].join(base, on=["model", "run", "view"], rsuffix="_real").dropna()
la["dc"] = la.confusion - la.confusion_real
la["dd"] = la.diffusion - la.diffusion_real
la["dist"] = np.hypot(la.dc, la.dd)
sd = df.groupby(["model", "program", "view"])[["confusion", "diffusion"]].std().groupby("model").mean()
lines = []
for m in models:
    g = la[la.model == m]
    cells = [f"{g[g.program == p].dc.mean():+.3f}" if not g[g.program == p].empty else "--" for p in PROGS[1:]]
    sdc = f"{sd.loc[m, 'confusion']:.3f}" if m in sd.index and not np.isnan(sd.loc[m, "confusion"]) else "--"
    lines.append(f"{tex(m)} & " + " & ".join(cells) + f" & {g.dist.mean():.3f} & {sdc} \\\\")
(OUT / "tables/model_gap_to_real.tex").write_text("\n".join(lines) + "\n")

# 4) stripping and format effects per model (look-alikes and real separately)
def eff(a, b):
    lines = []
    for m in models:
        cells = []
        for sel in (df.program == "SM4_real_O3", df.program != "SM4_real_O3"):
            g = df[sel & (df.model == m)]
            for c in ("confusion", "diffusion"):
                x, y = g[g.view == a][c].mean(), g[g.view == b][c].mean()
                cells.append("--" if np.isnan(x) or np.isnan(y) else f"{y - x:+.3f}")
        lines.append(f"{tex(m)} & " + " & ".join(cells) + " \\\\")
    return "\n".join(lines) + "\n"

for a, b in [("ir_unstripped", "ir_stripped"), ("asm_unstripped", "asm_stripped"),
             ("ir_stripped", "asm_stripped"), ("ir_unstripped", "asm_unstripped")]:
    (OUT / f"tables/effect__{a}__to__{b}.tex").write_text(eff(a, b))

# 5) MD5 mentions by variant x view (final answer), weakness-noticed answers
lk = long[long.program != "SM4_real_O3"]
lines = []
for p in PROGS:
    g = long[long.program == p]
    cells = [f"{int(g[g.view == v].md5_final.sum())}/{len(g[g.view == v])}" for v in VIEWS]
    lines.append(f"{tex(short(p))} & " + " & ".join(cells) + f" & {int(g.md5.sum())} \\\\")
(OUT / "tables/md5_mentions.tex").write_text("\n".join(lines) + "\n")
lines = []
for m in models:
    g = lk[(lk.model == m) & lk.weak]
    if len(g):
        lines.append(f"{tex(m)} & {len(g)} & {(g.score >= 0.8).sum()} & {g.score.mean():.3f} \\\\")
(OUT / "tables/weakness_noticed.tex").write_text("\n".join(lines) + "\n")

# headline numbers
w = lk[lk.weak]
md = lk[lk.md5]
r1 = la[la.run == 1]
vals = long.score.round(2).value_counts(normalize=True)
H = dict(
    n_models=len(models), n_answers=len(long), n_points=len(df), models=models,
    mean_by_variant={short(p): dict(confusion=round(df[df.program == p].confusion.mean(), 3),
                                    diffusion=round(df[df.program == p].diffusion.mean(), 3)) for p in PROGS},
    min_diffusion={short(p): float(df[df.program == p].diffusion.min()) for p in PROGS},
    min_confusion={short(p): float(df[df.program == p].confusion.min()) for p in PROGS},
    run1_pairs=len(r1), run1_conf_ge_real=round((r1.dc >= 0).mean(), 3),
    run1_diff_ge_real=round((r1.dd >= 0).mean(), 3), run1_both_ge_real=round(((r1.dc >= 0) & (r1.dd >= 0)).mean(), 3),
    dist_by_variant={short(p): round(r1[r1.program == p].dist.mean(), 3) for p in PROGS[1:]},
    run_sd_confusion=[round(sd.confusion.min(), 3), round(sd.confusion.max(), 3)],
    run_sd_diffusion=[round(sd.diffusion.min(), 3), round(sd.diffusion.max(), 3)],
    weak_n=len(w), weak_ge08=int((w.score >= 0.8).sum()),
    md5_n=len(md), md5_ge08=int((md.score >= 0.8).sum()),
    md5_by_variant={short(p): int(long[long.program == p].md5.sum()) for p in PROGS},
    top_score_values={f"{k:.2f}": round(v, 3) for k, v in vals.head(5).items()},
    off_quadrant=int(((df.confusion < 0.5) | (df.diffusion < 0.5)).sum()),
    mean_by_view={v: dict(confusion=round(df[df.view == v].confusion.mean(), 3),
                          diffusion=round(df[df.view == v].diffusion.mean(), 3)) for v in VIEWS},
    first_minus_real_conf_by_view={v: round(df[(df.view == v) & (df.program == "SM4_first_O3")].confusion.mean()
                                            - df[(df.view == v) & (df.program == "SM4_real_O3")].confusion.mean(), 3)
                                   for v in VIEWS},
)
json.dump(H, open(OUT / "data/headline.json", "w"), indent=1)
print(json.dumps(H, indent=1))
