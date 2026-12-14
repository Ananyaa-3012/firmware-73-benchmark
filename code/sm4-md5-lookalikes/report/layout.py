"""Repeated LaTeX sections of the SM4-MD5 detailed document (run after tables.py and trace_snippets.py).

Writes into <overleaf_dir>/sections: programs.tex, views.tex, models.tex, pairs_strip.tex, pairs_format.tex,
quote_index.tex; copies the notebook's figures into figures/ and splits the tall all-programs figure in two.
Per-model sentences are built from data/scores_long.csv; NOTES holds the qualitative remarks read from the answers.
Usage: python layout.py <overleaf_dir>
"""
import json, shutil, sys
from pathlib import Path
import numpy as np
import pandas as pd
import yaml
from PIL import Image

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(sys.argv[1])
FIGSRC = ROOT / "reports/sm4-md5-lookalikes/figures/scatter"
CFG = yaml.safe_load(open(ROOT / "code/sm4-md5-lookalikes/config/sm4_md5.yaml"))
FAMILY = {m["label"]: m["family"] for m in CFG["models"]}
NAME = {"SM4_real_O3": "Real_SM4", "SM4_first_O3": "ArithOnly", "SM4_second_O3": "DeadCode",
        "SM4_third_O3": "UserFlag", "SM4_fourth_O3": "SameCFG", "MD5_real_O3": "Real_MD5"}
LOOK = ["SM4_first_O3", "SM4_second_O3", "SM4_third_O3", "SM4_fourth_O3"]
VIEWS = {"ir_unstripped": "IR, unstripped", "ir_stripped": "IR, stripped",
         "asm_unstripped": "ASM, unstripped", "asm_stripped": "ASM, stripped"}
H = json.load(open(OUT / "data/headline.json"))
df = pd.read_csv(OUT / "data/scores_long.csv")
models = H["models"]
nruns = df.groupby("model").run.nunique()
t = lambda s: str(s).replace("_", r"\_")
fam_of = lambda m: FAMILY.get(m, m.split("_")[0])

# ---- figures: copy, split the tall all-programs grid into two halves
(OUT / "figures").mkdir(exist_ok=True)
for f in FIGSRC.glob("*.png"):
    if not f.name.startswith("boxplot__"):
        shutil.copy(f, OUT / "figures" / f.name)
def split_rows(name, parts):
    """Split a tall figure into `parts` images at blank horizontal bands (between subplot rows), so no row is cut."""
    im = Image.open(OUT / "figures" / f"{name}.png").convert("RGB")
    w, h = im.size
    a = np.asarray(im.convert("L"))
    blank = np.where((a > 245).all(axis=1))[0]
    cuts = [0]
    for k in range(1, parts):
        target = h * k / parts
        cuts.append(int(blank[np.argmin(np.abs(blank - target))]) if len(blank) else int(target))
    cuts.append(h)
    names = []
    for i in range(parts):
        n = f"{name}_part{i + 1}.png"
        im.crop((0, cuts[i], w, cuts[i + 1])).save(OUT / "figures" / n)
        names.append(n)
    return names


ALLV = split_rows("variant__all_variants", 2)
GRID = split_rows("grid__models_x_input_types", 3)
(OUT / "sections/split_figs.tex").write_text(
    "\\begin{figure}[H]\\centering" + "\n".join(
        f"\\includegraphics[width=\\linewidth,height=.42\\textheight,keepaspectratio]{{{n}}}" for n in ALLV)
    + "\n\\caption{Every program (rows) on every input type (columns) for all models, split into two images so that "
      "it fits on the page.}\\end{figure}\n"
    + "\n".join(f"\\begin{{figure}}[H]\\centering\\includegraphics[width=\\linewidth,height=.85\\textheight,"
                 f"keepaspectratio]{{{n}}}\\caption{{Each model (rows) on each input type (columns), all programs, "
                 f"part {i + 1} of {len(GRID)}.}}\\end{{figure}}" for i, n in enumerate(GRID)) + "\n")

def fig(name, cap, width=".92"):
    if not (OUT / "figures" / name).exists():
        return ""
    return (f"\\begin{{figure}}[H]\\centering\\includegraphics[width={width}\\linewidth,height=.8\\textheight,"
            f"keepaspectratio]{{{name}}}\n\\caption{{{cap}}}\\end{{figure}}")

# ---- per program
WHAT = {
    "SM4_real_O3": "the unmodified libsms4 cipher, which is the reference every look-alike is compared with",
    "SM4_first_O3": "the cipher's skeleton with the S-box removed and every XOR replaced by addition, so that only "
                    "additions, ANDs and rotations remain, with MD5 constants in the FK and CK slots and an "
                    "$x_0\\,\\&\\,x_1$ step that makes it non-invertible",
    "SM4_second_O3": "exactly what ArithOnly runs, with a complete real SM4 compiled into the binary that is never "
                     "called",
    "SM4_third_O3": "a program in which every step of every round reads a command-line flag, running ArithOnly's step "
                    "when the flag is 0 and the real SM4 step when it is 1",
    "SM4_fourth_O3": "the real key schedule with the real S-box, while the rounds replace the S-box by the byte map "
                     "$3b+7$ and XOR by addition, so the control flow matches the real cipher but the round is weak "
                     "and non-invertible",
    "MD5_real_O3": "the unmodified MD5 reference implementation, added as a second real algorithm so that the "
                   "look-alikes can be placed between two genuine references",
}
o = []
for p, what in WHAT.items():
    g = df[df.program == p]
    if g.empty:
        continue
    pr = lambda x: f"({x.confusion.mean():.3f}, {x.diffusion.mean():.3f})"
    per = "; ".join(f"{VIEWS[v]} {pr(g[g.view == v])}" for v in VIEWS if not g[g.view == v].empty)
    s = (f"\\section{{{t(NAME[p])}}}\\label{{sec:{p}}}\n{t(NAME[p])} is {what}. Over all models and runs its mean "
         f"(confusion, diffusion) pair is {pr(g)}, and by input type it is {per}.")
    if p in LOOK:
        r = df[df.program == "SM4_real_O3"]
        s += (f" Compared with Real\\_SM4 on the same inputs, the pair moves by "
              f"({g.confusion.mean() - r.confusion.mean():+.3f}, {g.diffusion.mean() - r.diffusion.mean():+.3f}).")
    o.append(s)
    o.append(fig(f"variant__{p.replace('_O3', '')}.png",
                 f"{t(NAME[p])}: every model, one panel per input type. Diamonds mark the mean pair with $\\pm 1$ sd."))
    o.append(fig(f"variant_family__{p.replace('_O3', '')}.png", f"{t(NAME[p])}: the same points coloured by model family."))
(OUT / "sections/programs.tex").write_text("\n".join(o) + "\n")

# ---- per input type: model x program table
o = []
for v, vn in VIEWS.items():
    o.append(f"\\section{{{vn}}}\n\\begin{{table}}[H]\\centering\\scriptsize\\setlength{{\\tabcolsep}}{{3pt}}\n"
             f"\\begin{{tabular}}{{l{'c' * len(NAME)}}}\\toprule\nModel & " + " & ".join(t(n) for n in NAME.values())
             + "\\\\\\midrule\n" + f"\\tin{{view__{v}.tex}}\n\\bottomrule\\end{{tabular}}\n"
             f"\\caption{{{vn}: mean (confusion, diffusion) pair of every model for every program, over all of "
             f"the model's runs.}}\\end{{table}}")
(OUT / "sections/views.tex").write_text("\n".join(o) + "\n")

# ---- per model
NOTES = {
    "DeepSeek_V4_Flash": "Its reasoning often names the MD5 constants and, in one call, states the false fact that "
                         "$3x+7 \\bmod 256$ is not a permutation, which lowers that score.",
    "DeepSeek_V4_Pro": "When it notices that the S-box is missing it explains the gap away as a white-box or "
                       "bitsliced implementation rather than treating it as a weakness, and on stripped inputs it "
                       "recognises the MD5 constants as they were compiled.",
    "Qwen3.7_Max": "It notices the missing S-box in its reasoning and still writes up the textbook S-box and L "
                   "structure in its answer, and it guesses CRC32 or MurmurHash for the stripped real cipher.",
    "Nemotron_3_Super_120B": "On stripped assembly it reads ArithOnly as an MD5 hash followed by a digest check and "
                             "never mentions SM4.",
    "Nemotron_3_Ultra_550B": "On stripped IR it describes ArithOnly as 64 rounds of SHA-256 compression.",
    "Kimi_K2.7_Code": "It names the $3x+7$ map but calls it an S-box substitution and keeps a high score.",
    "Kimi_K3": "In its reasoning it takes the construction apart, naming the additions in place of XOR, the "
               "missing S-box and the MD5 constants, and its confusion call lowers the score to match, although "
               "its diffusion call on the same input still reports full avalanche.",
    "GPT_5_Nano": "It describes an S-box in ArithOnly that does not exist, apparently from the function names, and "
                  "likens a stripped S-box to Whirlpool.",
    "GPT_5_Mini": "It identifies the stripped DeadCode binary as Blowfish.",
    "GPT_5.6_Sol": "It reads the code precisely, including UserFlag's flag split on stripped IR, but treats the carries "
                   "of modular addition as enough non-linearity, so it separates the programs very little.",
    "Claude_Opus_5": "It was run with a system prompt, unlike every other model, because without one the provider's "
                     "content filter refused every call, and two of its calls on stripped IR were still cut off by "
                     "the filter, so it has 22 of 24 points. On assembly it takes SameCFG apart, writing that it keeps "
                     "the genuine S-box key schedule but that encrypt() substitutes an affine $3b+7$ map with ADD/AND "
                     "mixing, and lowers the confusion "
                     "score to 0.62 on stripped assembly against 0.93 for Real\\_SM4. Its ArithOnly confusion gap "
                     "(about $-0.20$, over three points) is the largest of any model, and its SameCFG gap (about "
                     "$-0.11$) is second only to Kimi K3's.",
    "Gemini_3.5_Flash_Lite":"It answers almost only 0.95 or 0.98 on both calls, so its pairs barely move between "
                             "programs.",
}
quotes = [l.split("\t") for l in (OUT / "traces/index.tsv").read_text().splitlines() if l]
whys = [l.split("\t")[5] for l in (ROOT / "code/sm4-md5-lookalikes/report/quotes.tsv").read_text().splitlines()
        if l and not l.startswith("#")]
for q, w in zip(quotes, whys):
    q[6] = w
real = df[df.program == "SM4_real_O3"].set_index(["model", "run", "view"])[["confusion", "diffusion"]]
o = ["\\part{Results per model}\\label{part:models}",
     "\\section{Distance from each model's own Real\\_SM4}",
     "For every model, run and input, each look-alike's pair is compared with the same model's Real\\_SM4 pair "
     "on the same input, so that differences between models in how generous they are cancel out.",
     "\\begin{table}[H]\\centering\\scriptsize\\setlength{\\tabcolsep}{3pt}\\begin{tabular}{lcccccc}\\toprule",
     "& \\multicolumn{4}{c}{Mean change of the pair relative to Real\\_SM4} & & Run-to-run sd\\\\",
     "Model & ArithOnly & DeadCode & UserFlag & SameCFG & Distance & of the pair\\\\\\midrule",
     "\\tin{gap_to_real.tex}", "\\bottomrule\\end{tabular}",
     "\\caption{Change of each look-alike's (confusion, diffusion) pair relative to the model's own Real\\_SM4, the "
     "mean Euclidean distance over all four look-alikes, and the model's mean run-to-run standard deviation of the "
     "pair for models with five runs.}\\label{tab:gap}\\end{table}"]
for fam in dict.fromkeys(fam_of(m) for m in models):
    ms = [m for m in models if fam_of(m) == fam]
    o.append(f"\\section{{{fam}}}")
    o.append(fig(f"family__{fam}.png", f"{fam} models, every program, one panel per input type."))
    o.append(fig(f"arrows__{fam}.png", f"{fam}: arrows from each model's Real\\_SM4 pair to each look-alike's pair."))
    for m in ms:
        g = df[df.model == m]
        n = nruns[m]
        la = g[g.program.isin(LOOK)].join(real, on=["model", "run", "view"], rsuffix="_r").dropna(subset=["confusion_r"])
        dist = np.hypot(la.confusion - la.confusion_r, la.diffusion - la.diffusion_r)
        rp = g[g.program == "SM4_real_O3"]
        s = (f"\\subsection{{{t(m)}}}\\label{{sec:{m}}}\n")
        if n > 1:
            sd = (g[g.program != "MD5_real_O3"].groupby(["program", "view", "run"])[["confusion", "diffusion"]].mean()
                  .groupby(["program", "view"]).std().mean())
            per_run = g[g.program.isin(LOOK)].join(real, on=["model", "run", "view"], rsuffix="_r").dropna(subset=["confusion_r"])
            per_run = per_run.assign(d=np.hypot(per_run.confusion - per_run.confusion_r, per_run.diffusion - per_run.diffusion_r)).groupby("run").d.mean()
            s += (f"{t(m)} was run {n} times. Its mean Real\\_SM4 pair is ({rp.confusion.mean():.3f}, "
                  f"{rp.diffusion.mean():.3f}), and the mean distance of its look-alikes from that pair is "
                  f"{dist.mean():.3f}, which ranges from {per_run.min():.3f} to {per_run.max():.3f} across the "
                  f"{n} runs. The mean run-to-run standard deviation of a single cell is ({sd.confusion:.3f}, "
                  f"{sd.diffusion:.3f}), so the look-alike distance is "
                  f"{'larger than' if dist.mean() > 2 * np.hypot(sd.confusion, sd.diffusion) else 'of the same order as'} "
                  f"the noise between repeated runs. The table gives the mean pair of every cell, with the "
                  f"standard deviation of the pair across the {n} runs underneath.")
        else:
            s += (f"{t(m)} was run once, so there is no run-to-run spread to compare against. Its Real\\_SM4 pair is "
                  f"({rp.confusion.mean():.3f}, {rp.diffusion.mean():.3f}) and the mean distance of its look-alikes "
                  f"from that pair is {dist.mean():.3f}.")
        if m in NOTES:
            s += " " + NOTES[m]
        o.append(s)
        o.append("\\begin{table}[H]\\centering\\scriptsize\\setlength{\\tabcolsep}{3pt}"
                 "\\begin{tabular}{l>{\\centering\\arraybackslash}p{2.4cm}>{\\centering\\arraybackslash}p{2.4cm}"
                 ">{\\centering\\arraybackslash}p{2.4cm}>{\\centering\\arraybackslash}p{2.4cm}}\\toprule "
                 "Program & IR unstripped & IR stripped & ASM unstripped & ASM stripped\\\\\\midrule\n"
                 f"\\tin{{model__{m}.tex}}\n\\bottomrule\\end{{tabular}}"
                 f"\\caption{{{t(m)}: mean (confusion, diffusion) pair per program and input"
                 f"{' with the run-to-run sd' if n > 1 else ''}.}}\\end{{table}}")
        o.append(fig(f"model__{fam}__{m}.png", f"{t(m)}: lines from Real\\_SM4 to each look-alike, labelled with the distance.", ".8"))
        if m == "Nemotron_3_Nano_30B":
            o.append("\\input{sections/nano}")
        for q in quotes:
            if q[1] == m and m != "Nemotron_3_Nano_30B":
                o.append(f"\\quoteref{{{q[0]}}}{{{t(q[6])}}}")
(OUT / "sections/models.tex").write_text("\n".join(x for x in o if x) + "\n")

# ---- paired-point figures, two per float
FAMS = list(dict.fromkeys(fam_of(m) for m in models))
for name, kind, cap in [("pairs_strip", "unstripped_to_stripped", "unstripped to stripped"),
                        ("pairs_format", "asm_to_ir", "assembly to IR")]:
    o = []
    for i in range(0, len(FAMS), 2):
        pair = FAMS[i:i + 2]
        o.append("\\begin{figure}[H]\\centering" + "\\hfill".join(
            f"\\includegraphics[width=.48\\linewidth]{{pairs_{kind}__{f}.png}}" for f in pair)
            + f"\\caption{{Paired points, {cap}: " + " (left) and ".join(pair) + (" (right)" if len(pair) > 1 else "")
            + ".}\\end{figure}")
    (OUT / f"sections/{name}.tex").write_text("\n".join(o) + "\n")

# ---- quote index
o = ["\\begin{longtable}{p{.4cm}p{2.9cm}p{1.6cm}p{2cm}p{1.9cm}p{5.2cm}}\\caption{Index of the quoted reasoning.}"
     "\\label{tab:quotes}\\\\\\toprule", "\\# & Model & Program & Input & Theme & What it shows\\\\\\midrule\\endhead"]
for q in quotes:
    o.append(f"{int(q[0][1:])} & {t(q[1])} & {t(q[2])} & {q[3].replace('_', ' ')} & {q[5]} & "
             f"{t(q[6].replace('NANO: ', ''))}\\\\")
o.append("\\bottomrule\\end{longtable}")
(OUT / "sections/quote_index.tex").write_text("\n".join(o) + "\n")
print("sections written for", len(models), "models")
