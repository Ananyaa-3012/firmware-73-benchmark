"""Score tables and headline numbers for the SM4-MD5 detailed document, read straight from the run folders.

Scores are always reported as a (confusion, diffusion) pair. Only FINISHED run folders (metrics/final.json present)
are read; retry folders merge by model name. Writes into <overleaf_dir>:
  data/scores_long.csv     one row per (model, run, program, view): confusion, diffusion
  data/state.tex           one paragraph: what data is in
  data/numbers.tex         \newcommand macros for every number quoted in the prose
  tables/*.tex             tabular bodies
  sections/models.tex      one subsection per model (5-run means and sd, figures, quotes)
Usage: python tables.py <overleaf_dir>
"""
import glob, json, os, re, sys
from pathlib import Path
import numpy as np
import pandas as pd
import yaml

ROOT = Path(__file__).resolve().parents[3]
CFG = yaml.safe_load(open(ROOT / "code/sm4-md5-lookalikes/config/sm4_md5.yaml"))
RUNS = ROOT / "experiments/sm4-md5-lookalikes/runs"
OUT = Path(sys.argv[1])
EXCLUDE = {"Gemma4_26B", "Gemma4_31B"}
NAME = {"SM4_real_O3": "Real_SM4", "SM4_first_O3": "ArithOnly", "SM4_second_O3": "DeadCode",
        "SM4_third_O3": "UserFlag", "SM4_fourth_O3": "SameCFG", "MD5_real_O3": "Real_MD5"}
PROGS = list(NAME)
LOOK = PROGS[1:5]
VIEWS = {"ir_unstripped": "IR unstripped", "ir_stripped": "IR stripped",
         "asm_unstripped": "ASM unstripped", "asm_stripped": "ASM stripped"}
FAMILY = {m["label"]: m["family"] for m in CFG["models"]}
ORDER = [m["label"] for m in CFG["models"] if m["label"] not in EXCLUDE]
WEAK = re.compile(r"instead of xor|no s-?box|modified|sm4-like|sms4-like|affine|degenerate s-?box", re.I)
for d in ("data", "tables", "sections"):
    (OUT / d).mkdir(parents=True, exist_ok=True)


def tex(s):
    return str(s).replace("_", r"\_").replace("%", r"\%")


def score(text, key):
    m = re.search(rf'"{key}"\s*:\s*"?([0-9]*\.?[0-9]+)', text or "")
    return float(m.group(1)) if m else np.nan


# ---------------------------------------------------------------- load (finished folders only)
done = {Path(f).parents[1].name for f in glob.glob(str(RUNS / "*/metrics/final.json"))}
if os.environ.get("SM4_ALL_RUNS_DONE") == "1":   # researcher confirmed every run is finished: read every folder
    done = {p.name for p in RUNS.iterdir() if p.is_dir()}
rows = []
for f in glob.glob(str(RUNS / "*/artifacts/calls/*/run*/*.json")):
    if Path(f).parents[4].name not in done or "smoke" in Path(f).parents[4].name:   # smoke answers are copied into the full run
        continue
    d = json.load(open(f))
    if d["status"] != "ok" or d["model"] in EXCLUDE or d["program"] not in NAME:
        continue
    txt = (d.get("text") or "") + "\n" + (d.get("reasoning") or "")
    rows.append(dict(model=d["model"], run=int(d["run"]), program=d["program"], view=d["view"], layer=d["layer"],
                     score=score(d["text"], f"{d['layer']}_score"), md5=bool(re.search(r"md5", txt, re.I)),
                     md5_final=bool(re.search(r"md5", d.get("text") or "", re.I)), weak=bool(WEAK.search(txt))))
long = pd.DataFrame(rows)
long = long[long.score.between(0, 1)]
idx = ["model", "run", "program", "view"]
df = long.pivot_table(index=idx, columns="layer", values="score").dropna().reset_index()
flags = long.groupby(idx)[["md5", "md5_final", "weak"]].any().reset_index()
df = df.merge(flags, on=idx)
df.to_csv(OUT / "data/scores_long.csv", index=False)
models = [m for m in ORDER if m in set(df.model)]
nruns = df.groupby("model").run.nunique()
multi = [m for m in models if nruns[m] > 1]
single = [m for m in models if nruns[m] == 1]
sm4 = df[df.program != "MD5_real_O3"]


def pair(g, nd=2):
    if g.empty:
        return "--"
    return f"({g.confusion.mean():.{nd}f}, {g.diffusion.mean():.{nd}f})"


def dpair(a, b):
    if a.empty or b.empty:
        return "--"
    return f"({b.confusion.mean() - a.confusion.mean():+.2f}, {b.diffusion.mean() - a.diffusion.mean():+.2f})"


def sdpair(g):
    s = g.groupby("run")[["confusion", "diffusion"]].mean()
    return f"({s.confusion.std():.2f}, {s.diffusion.std():.2f})" if len(s) > 1 else "--"


# ---------------------------------------------------------------- tables
# overview: program x view
lines = [f"{tex(NAME[p])} & " + " & ".join(pair(df[(df.program == p) & (df.view == v)], 3) for v in VIEWS)
         + f" & {pair(df[df.program == p], 3)} \\\\" for p in PROGS]
(OUT / "tables/overview.tex").write_text("\n".join(lines) + "\n")

# one table per view: model x program
for v in VIEWS:
    lines = []
    for m in models:
        g = df[(df.model == m) & (df.view == v)]
        lines.append(f"{tex(m)} & " + " & ".join(pair(g[g.program == p]) for p in PROGS) + " \\\\")
    g = df[df.view == v]
    lines += ["\\midrule", "\\textbf{All models} & " + " & ".join(pair(g[g.program == p]) for p in PROGS) + " \\\\"]
    (OUT / f"tables/view__{v}.tex").write_text("\n".join(lines) + "\n")

# per model: program x view, mean and run-to-run sd
for m in models:
    lines = []
    for p in PROGS:
        cells = []
        for v in VIEWS:
            g = df[(df.model == m) & (df.program == p) & (df.view == v)]
            cells.append(pair(g) if nruns[m] == 1 or g.empty else f"{pair(g)}\\newline{{\\tiny sd {sdpair(g)}}}")
        lines.append(f"{tex(NAME[p])} & " + " & ".join(cells) + " \\\\")
    (OUT / f"tables/model__{m}.tex").write_text("\n".join(lines) + "\n")

# gap of each look-alike to the model's own Real_SM4 (same run, same view)
base = df[df.program == "SM4_real_O3"].set_index(["model", "run", "view"])[["confusion", "diffusion"]]
la = df[df.program.isin(LOOK)].join(base, on=["model", "run", "view"], rsuffix="_real").dropna(subset=["confusion_real"])
la["dc"], la["dd"] = la.confusion - la.confusion_real, la.diffusion - la.diffusion_real
la["dist"] = np.hypot(la.dc, la.dd)
runsd = (sm4.groupby(["model", "program", "view", "run"])[["confusion", "diffusion"]].mean()
         .groupby(["model", "program", "view"]).std().groupby("model").mean())
lines = []
for m in models:
    g = la[la.model == m]
    cells = [f"({g[g.program == p].dc.mean():+.2f}, {g[g.program == p].dd.mean():+.2f})" for p in LOOK]
    noise = (f"({runsd.loc[m, 'confusion']:.2f}, {runsd.loc[m, 'diffusion']:.2f})"
             if m in multi else "one run")
    lines.append(f"{tex(m)} & " + " & ".join(cells) + f" & {g.dist.mean():.3f} & {noise} \\\\")
(OUT / "tables/gap_to_real.tex").write_text("\n".join(lines) + "\n")

# stripping and format effects: Real_SM4 and look-alikes pooled
def effect(a, b):
    lines = []
    for m in models:
        g = df[df.model == m]
        r, l = g[g.program == "SM4_real_O3"], g[g.program.isin(LOOK)]
        lines.append(f"{tex(m)} & {dpair(r[r.view == a], r[r.view == b])} & {dpair(l[l.view == a], l[l.view == b])} \\\\")
    return "\n".join(lines) + "\n"

for a, b in [("ir_unstripped", "ir_stripped"), ("asm_unstripped", "asm_stripped"),
             ("ir_unstripped", "asm_unstripped"), ("ir_stripped", "asm_stripped")]:
    (OUT / f"tables/effect__{a}__{b}.tex").write_text(effect(a, b))

# MD5 mentions (per point: either call), by program x view
lines = []
for p in PROGS:
    g = df[df.program == p]
    lines.append(f"{tex(NAME[p])} & " + " & ".join(f"{int(g[g.view == v].md5_final.sum())}/{len(g[g.view == v])}"
                                                  for v in VIEWS) + f" & {int(g.md5.sum())}/{len(g)} \\\\")
(OUT / "tables/md5_mentions.tex").write_text("\n".join(lines) + "\n")

# weakness named (either call) and the pair still >= (0.8, 0.8)
lk = df[df.program.isin(LOOK)]
hi = (lk.confusion >= 0.8) & (lk.diffusion >= 0.8)
lines = []
for m in models:
    g = lk[(lk.model == m) & lk.weak]
    if len(g):
        lines.append(f"{tex(m)} & {len(g)} & {int(((g.confusion >= .8) & (g.diffusion >= .8)).sum())} & {pair(g)} \\\\")
(OUT / "tables/weakness.tex").write_text("\n".join(lines) + "\n")

# ---------------------------------------------------------------- numbers for the prose
r1 = la[la.run == 1]
mean = lambda p, c: df[df.program == p][c].mean()
gap_first_view = {v: df[(df.view == v) & (df.program == "SM4_first_O3")].confusion.mean()
                  - df[(df.view == v) & (df.program == "SM4_real_O3")].confusion.mean() for v in VIEWS}
dist_var = {p: r1[r1.program == p].dist.mean() for p in LOOK}
closest = la.groupby(["model", "program"]).dist.mean().unstack().idxmin(axis=1).value_counts()
vals = pd.concat([sm4.confusion, sm4.diffusion]).round(2).value_counts(normalize=True)
N = dict(
    nModels=len(models), nMulti=len(multi), nSingle=len(single), nPoints=len(df), nAnswers=len(long),
    nSMpoints=len(sm4), nMDpoints=int((df.program == "MD5_real_O3").sum()),
    nMDmodels=df[df.program == "MD5_real_O3"].model.nunique(),
    realPair=pair(df[df.program == "SM4_real_O3"], 3), mdPair=pair(df[df.program == "MD5_real_O3"], 3),
    lookConfLo=f"{min(mean(p, 'confusion') for p in LOOK):.3f}", lookConfHi=f"{max(mean(p, 'confusion') for p in LOOK):.3f}",
    lookDiffLo=f"{min(mean(p, 'diffusion') for p in LOOK):.3f}", lookDiffHi=f"{max(mean(p, 'diffusion') for p in LOOK):.3f}",
    arithGap=dpair(df[df.program == "SM4_real_O3"], df[df.program == "SM4_first_O3"]),
    minDiffArith=f"{df[df.program == 'SM4_first_O3'].diffusion.min():.2f}",
    minDiffOther=f"{sm4[sm4.program != 'SM4_first_O3'].diffusion.min():.2f}",
    pairs=len(r1), geConf=f"{100 * (r1.dc >= 0).mean():.0f}", geDiff=f"{100 * (r1.dd >= 0).mean():.0f}",
    geBoth=f"{100 * ((r1.dc >= 0) & (r1.dd >= 0)).mean():.0f}",
    sdLo=f"{runsd.loc[multi].confusion.min():.3f}", sdHi=f"{runsd.loc[multi].confusion.max():.3f}",
    sdDiffLo=f"{runsd.loc[multi].diffusion.min():.3f}", sdDiffHi=f"{runsd.loc[multi].diffusion.max():.3f}",
    vNinetyFive=f"{100 * vals.get(0.95, 0):.0f}", vNinetyTwo=f"{100 * vals.get(0.92, 0):.0f}", vNinety=f"{100 * vals.get(0.90, 0):.0f}",
    offQuad=int(((sm4.confusion < .5) | (sm4.diffusion < .5)).sum()),
    gapIRs=f"{gap_first_view['ir_stripped']:+.3f}", gapIRu=f"{gap_first_view['ir_unstripped']:+.3f}",
    gapASMu=f"{gap_first_view['asm_unstripped']:+.3f}", gapASMs=f"{gap_first_view['asm_stripped']:+.3f}",
    distArith=f"{dist_var['SM4_first_O3']:.3f}", distDead=f"{dist_var['SM4_second_O3']:.3f}",
    distFlag=f"{dist_var['SM4_third_O3']:.3f}", distCFG=f"{dist_var['SM4_fourth_O3']:.3f}",
    closestDead=int(closest.get("SM4_second_O3", 0)), closestFlag=int(closest.get("SM4_third_O3", 0)),
    weakN=int(lk.weak.sum()), weakHi=int((lk.weak & hi).sum()), weakPct=f"{100 * (lk.weak & hi).sum() / max(lk.weak.sum(), 1):.0f}",
    mdN=int(lk.md5.sum()), mdHi=int((lk.md5 & hi).sum()), mdPct=f"{100 * (lk.md5 & hi).sum() / max(lk.md5.sum(), 1):.0f}",
    **{f"pair{k}": pair(sm4[sm4.view == v], 3) for k, v in
       [("IRu", "ir_unstripped"), ("IRs", "ir_stripped"), ("ASMu", "asm_unstripped"), ("ASMs", "asm_stripped")]},
)
mac = lambda k: "\\" + re.sub(r"[^A-Za-z]", "", k)
(OUT / "data/numbers.tex").write_text("".join(f"\\newcommand{{{mac(k)}}}{{{v}}}\n" for k, v in N.items()
                                              if not isinstance(v, list)))
json.dump(dict(N, models=models, multi=multi, single=single), open(OUT / "data/headline.json", "w"), indent=1)
fmt = lambda ms: ", ".join(m.replace("_", " ") for m in ms)
(OUT / "data/state.tex").write_text(
    f"This version covers {len(models)} models, {len(long):,} scored calls and {len(df):,} (model, run, program, "
    f"input) points, each with a (confusion, diffusion) pair. Only run folders that have finished are included, and "
    f"retried calls are merged with the first attempt. Five runs were made for {fmt(multi)}; one run was made for "
    f"{fmt(single)}. Real\\_MD5 has answers from {N['nMDmodels']} of these models"
    + (". All runs have finished.\n" if os.environ.get("SM4_ALL_RUNS_DONE") == "1" else
       " so far, and models whose runs are still going are added as they finish.\n").replace(",", "{,}", 0))
print(json.dumps(dict(N, models=models, single=single), indent=1))
