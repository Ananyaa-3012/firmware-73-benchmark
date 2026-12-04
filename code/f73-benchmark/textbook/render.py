"""Render the generated LaTeX of the textbook from reports/f73-benchmark/f73_textbook/data and the knowledge base.

Writes into <overleaf>/:
  gen/models/<family>/<model>.tex    one chapter per model: card, coverage, findings, one section per variant,
                                     one subsection per generation (table, scatter, notable programs, anomalies),
                                     with \\IfFileExists hooks for prose/<model>/{intro,<variant>__<gen>,summary}.tex
  gen/part2.tex                      \\input of all model chapters grouped by family
  gen/findings.tex, gen/coverage.tex, gen/programs.tex, gen/model_table.tex, gen/scores_appendix.tex
Run with the 'firmware' env:  python code/f73-benchmark/textbook/render.py
"""
import json
import re
import sqlite3
from collections import defaultdict
from pathlib import Path

import pandas as pd
import yaml

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
RC, KB = ALL["report"], ALL["kb"]
DATA = Path(RC["out_data"])
OL = Path(RC["overleaf_dir"])
GEN = OL / "gen"
GL, VL = RC["gen_labels"], RC["variant_labels"]


def tex(s):
    s = str(s)
    for a, b in (("\\", r"\textbackslash{}"), ("&", r"\&"), ("%", r"\%"), ("$", r"\$"), ("#", r"\#"),
                 ("_", r"\_"), ("{", r"\{"), ("}", r"\}"), ("~", r"\textasciitilde{}"), ("^", r"\^{}")):
        s = s.replace(a, b)
    return s


def tt(s):
    return r"\texttt{" + tex(s).replace(r"\_", r"\_\allowbreak{}").replace("-", r"-\allowbreak{}") + "}"


def f2(x):
    return "--" if x is None else f"{x:.2f}"


def slug(*parts):
    return "__".join(p.replace(".", "_") for p in parts)


def plist(pairs, limit=None):
    pairs = pairs[:limit] if limit else pairs
    return ", ".join(f"{tt(a)} ({f2(v)})" for a, v in pairs) if pairs else "none"


def unit_table(c, d):
    rows = [("Run numbers (published)", lambda L: ", ".join(map(str, L.get("runs", []))) or "--"),
            ("Programs scored", lambda L: str(L.get("n_programs", 0))),
            ("Mean score", lambda L: f2(L.get("mean"))),
            ("Mean: block", lambda L: f2((L.get("class_means") or {}).get("block"))),
            ("Mean: stream", lambda L: f2((L.get("class_means") or {}).get("stream"))),
            ("Mean: hash", lambda L: f2((L.get("class_means") or {}).get("hash"))),
            ("Mean: other", lambda L: f2((L.get("class_means") or {}).get("other"))),
            ("AUC block vs rest", lambda L: f2(L.get("auc_block_vs_rest"))),
            ("AUC crypto vs other", lambda L: f2(L.get("auc_crypto_vs_other"))),
            ("Mean run-to-run SD", lambda L: f2(L.get("mean_within_sd"))),
            (f"Programs crossing {RC['flip_threshold']}", lambda L: str(len(L.get("flips", [])))),
            ("Distinct score values", lambda L: str(L.get("distinct_values", "--"))),
            ("Most common value (share)", lambda L: f"{L['mode_value']:.2f} ({L['mode_share']:.0%})".replace("%", r"\%")
             if L.get("mode_value") is not None else "--"),
            ("Share of 0 / of 1", lambda L: f"{L['share_0']:.0%} / {L['share_1']:.0%}".replace("%", r"\%")
             if L.get("share_0") is not None else "--")]
    out = [r"\begin{tabular}{lcc}", r"\toprule", r" & Confusion & Diffusion \\", r"\midrule"]
    for name, fn in rows:
        out.append(f"{name} & {fn(c)} & {fn(d)} \\\\")
    out += [r"\bottomrule", r"\end{tabular}"]
    return "\n".join(out)


def unit_bullets(c, d):
    b = []
    for L, name in ((c, "Confusion"), (d, "Diffusion")):
        if not L.get("n_programs"):
            continue
        b.append(rf"\item \textbf{{{name}.}} Highest: {plist(L['top'])}. Lowest: {plist(L['bottom'])}.")
        if L.get("unstable"):
            b.append(rf"\item {name}, largest run-to-run SD: {plist(L['unstable'])}.")
        if L.get("flips"):
            b.append(rf"\item {name}, programs scored on both sides of {RC['flip_threshold']}: "
                     + ", ".join(tt(a) for a in L["flips"]) + ".")
        if L.get("block_low"):
            b.append(rf"\item {name}, block ciphers below {RC['disagree_block_below']}: {plist(L['block_low'])}.")
        if L.get("other_high"):
            b.append(rf"\item {name}, non-cryptographic programs above {RC['disagree_other_above']}: "
                     f"{plist(L['other_high'], 12)}.")
        if L.get("missing_programs") and len(L["missing_programs"]) < 73:
            mp = L["missing_programs"]
            b.append(rf"\item {name}, programs with no published score ({len(mp)}): "
                     + ", ".join(tt(a) for a in mp[:40]) + (" \\dots" if len(mp) > 40 else "") + ".")
        lab = L.get("labels") or {}
        if lab:
            title = "key-dependence labels" if name == "Confusion" else "diffusion levels"
            b.append(rf"\item {name}, {title}: " + ", ".join(f"{tex(k)} {v}" for k, v in lab.items()) + ".")
    for L, name in ((c, "Confusion"), (d, "Diffusion")):
        st = {k: v for k, v in (L.get("status") or {}).items() if k != "done"}
        if st or L.get("errors"):
            b.append(rf"\item {name}, answers not done: " + ", ".join(f"{tex(k)} {v}" for k, v in st.items())
                     + (("; error categories: " + ", ".join(f"{tex(k)} {v}" for k, v in L["errors"].items()))
                        if L.get("errors") else "") + ".")
        fl = {k: v for k, v in (L.get("flags") or {}).items() if not k.startswith(("score_", "status_"))}
        if fl:
            b.append(rf"\item {name}, detector flags: " + ", ".join(f"{tex(k)} {v}" for k, v in fl.items())
                     + (("; reviewed sample: " + ", ".join(f"{tex(k)} {v}" for k, v in L["verdicts"].items()))
                        if L.get("verdicts") else "") + ".")
    c0 = c if c.get("rows") else d
    prov = ", ".join(f"{tex(k)} {v}" for k, v in (c0.get("providers") or {}).items())
    b.append(rf"\item Calls: {tex(c0.get('first_call') or '--')} to {tex(c0.get('last_call') or '--')}"
             + (f"; providers: {prov}" if prov else "")
             + f"; tokens in/out {(c.get('in_tokens', 0) + d.get('in_tokens', 0)):,} / "
               f"{(c.get('out_tokens', 0) + d.get('out_tokens', 0)):,}; cost \\${(c.get('cost_usd') or 0) + (d.get('cost_usd') or 0):.2f}.")
    return "\\begin{itemize}[leftmargin=*]\n" + "\n".join(b) + "\n\\end{itemize}"


def prose_hook(model, name):
    p = f"prose/{model}/{name}.tex"
    return rf"\IfFileExists{{{p}}}{{\input{{{p}}}}}{{}}"


def nice(label):
    return label.replace("_", " ")


def model_chapter(m, units, figs, findings):
    k = m["key"]
    m = dict(m, label=nice(m["label"]))
    L = [rf"\chapter{{{tex(m['label'])}}}", rf"\label{{ch:{k}}}", prose_hook(k, "intro"),
         r"\section*{Model card}", r"\begin{tabular}{ll}", r"\toprule"]
    card = [("Model key", tt(k)), ("Family", m["family"]), ("API route", ", ".join(m["api"])),
            ("Temperature", ", ".join(str(t) for t in m["temperature"]) or "--"),
            ("Reasoning setting", ", ".join(m["reasoning"]) or "--"),
            ("In current registry", "yes" if m["in_registry"] else "no (legacy key)"),
            ("First / last call", f"{tex(m['first_call'] or '--')} / {tex(m['last_call'] or '--')}"),
            ("Answers stored (confusion + diffusion)", f"{m['answers']:,} in {m['answers'] // 2:,} result rows (done {m['done']:,})"),
            ("Status counts", ", ".join(f"{tex(a)} {b}" for a, b in m["status"].items())),
            ("Error categories", ", ".join(f"{tex(a)} {b}" for a, b in m["errors"].items()) or "none"),
            ("Tokens in / out", f"{m['in_tokens']:,} / {m['out_tokens']:,}"),
            ("Recorded cost", f"\\${m['cost_usd']:.2f} ("
             + ", ".join(f"{tex(a)} {b}" for a, b in m["cost_sources"].items()) + ")"),
            ("Providers", ", ".join(f"{tex(a)} {b}" for a, b in m["providers"].items()) or "--")]
    for reg_k, reg_v in m["registry"].items():
        card.append((f"Registry {tex(reg_k)}", tex(reg_v)))
    for a, b in card:
        L.append(rf"{a} & \parbox[t]{{0.68\linewidth}}{{\raggedright {b}}} \\")
    L += [r"\bottomrule", r"\end{tabular}", "", r"\subsection*{Coverage (published runs / programs)}"]
    gens = [g for g in RC["gen_order"] if g in m["gens"]]
    L += [r"\begin{tabular}{l" + "c" * len(gens) + "}", r"\toprule",
          "Variant & " + " & ".join(GL[g] for g in gens) + r" \\", r"\midrule"]
    for v in RC["variant_order"]:
        cells = [f"{m['coverage'][f'{v}|{g}']['runs']} / {m['coverage'][f'{v}|{g}']['programs']}"
                 if f"{v}|{g}" in m["coverage"] else "--" for g in gens]
        L.append(f"{VL[v]} & " + " & ".join(cells) + r" \\")
    L += [r"\bottomrule", r"\end{tabular}", ""]
    mf = [f for f in findings if f["scope"] in (k, k.rsplit("-cli", 1)[0]) or k in f["statement"]]
    if mf:
        L += [r"\subsection*{Verified findings that concern this model}", r"\begin{itemize}[leftmargin=*]"]
        L += [rf"\item \textbf{{{f['id']}}} ({f['severity']}): {tex(f['statement'])}" for f in mf]
        L += [r"\end{itemize}"]
    by_var = defaultdict(dict)
    for u in units:
        by_var[u["variant"]][u["gen"]] = u
    for v in RC["variant_order"]:
        if v not in by_var:
            L += [rf"\section{{{VL[v]}}}", rf"No answers were stored for {tex(m['label'])} on this variant."]
            continue
        L += [rf"\section{{{VL[v]}}}"]
        for g in RC["gen_order"]:
            if g not in by_var[v]:
                continue
            u = by_var[v][g]
            c, d = u["layers"].get("confusion", {}), u["layers"].get("diffusion", {})
            L += [rf"\subsection{{{GL[g]}}}", rf"\label{{sec:{slug(k, v, g)}}}"]
            fig = figs.get(f"{k}|{v}|{g}")
            if fig:
                L += [r"\begin{figure}[H]\centering", r"\begin{minipage}[c]{0.5\linewidth}\small",
                      unit_table(c, d), r"\end{minipage}\hfill",
                      r"\begin{minipage}[c]{0.46\linewidth}\centering",
                      rf"\includegraphics[width=\linewidth]{{figures/{fig}}}", r"\end{minipage}",
                      rf"\caption{{{tex(m['label'])}, {VL[v]}, {GL[g]} inputs: per-program mean scores over runs "
                      rf"(whiskers: SD across runs).}}", r"\end{figure}"]
            else:
                L += [r"\begin{center}\small", unit_table(c, d), r"\end{center}"]
            L += [unit_bullets(c, d), prose_hook(k, f"{v}__{g}")]
    L += [r"\section{Summary}", prose_hook(k, "summary")]
    return "\n".join(L) + "\n"


def across_tables(units, models):
    """Part III: per generation, one table of block-vs-rest AUC and one of run-to-run SD (model x variant)."""
    lab = {m["key"]: nice(m["label"]) for m in models}
    idx = {(u["model"], u["variant"], u["gen"]): u for u in units}
    short = {"unstripped-ir": "uIR", "stripped-ir": "sIR", "unstripped-asm": "uASM", "stripped-asm": "sASM",
             "combined-unstripped": "cU", "combined-stripped": "cS"}
    out = []
    for g in RC["gen_order"]:
        if g == "untagged":
            continue
        ms = sorted({u["model"] for u in units if u["gen"] == g}, key=lambda k: lab.get(k, k).lower())
        vs = [v for v in RC["variant_order"] if any(u["variant"] == v and u["gen"] == g for u in units)]
        if not ms:
            continue
        out.append(rf"\section{{{GL[g]} inputs}}")
        for metric, title in (("auc_block_vs_rest", "AUC block vs rest (confusion / diffusion)"),
                              ("mean_within_sd", "Mean run-to-run SD (confusion / diffusion)")):
            out += [rf"\subsection*{{{title}}}", r"{\small\setlength{\tabcolsep}{3pt}",
                    r"\begin{longtable}{l" + "c" * len(vs) + "}", r"\toprule",
                    "Model & " + " & ".join(short[v] for v in vs) + r" \\", r"\midrule", r"\endhead"]
            for mk in ms:
                cells = []
                for v in vs:
                    u = idx.get((mk, v, g))
                    if not u:
                        cells.append("")
                        continue
                    c = u["layers"].get("confusion", {}).get(metric)
                    d = u["layers"].get("diffusion", {}).get(metric)
                    nc = any(u["layers"].get(L, {}).get("near_constant") for L in ("confusion", "diffusion"))
                    cell = f"{f2(c)}/{f2(d)}"
                    cells.append(cell + (r"$^\ast$" if nc and metric == "auc_block_vs_rest" and cell else ""))
                out.append(rf"\hyperref[ch:{mk}]{{{tex(lab.get(mk, mk))}}} & " + " & ".join(cells) + r" \\")
            out += [r"\bottomrule", r"\end{longtable}}"]
    out.append(r"\noindent{\small uIR/sIR: unstripped/stripped IR; uASM/sASM: unstripped/stripped assembly; "
               r"cU/cS: combined unstripped/stripped. $^\ast$: one score value covers 80\% or more of the answers "
               r"in that cell. Empty: no answers; --: fewer than two runs (SD) or a class missing (AUC).}")
    return "\n".join(out) + "\n"


def md_inline(t):
    """Markdown inline -> LaTeX: escape, then `code` and **bold**."""
    parts = re.split(r"(`[^`]*`)", t)
    out = []
    for p in parts:
        if p.startswith("`") and p.endswith("`") and len(p) > 1:
            out.append(tt(p[1:-1]))
        else:
            q = tex(p)
            q = re.sub(r"\*\*(.+?)\*\*", r"\\textbf{\1}", q)
            out.append(q)
    return "".join(out)


def errors_catalogue(md_path):
    """experimental_errors.md (E1-E49) -> LaTeX, content unchanged."""
    lines = Path(md_path).read_text().splitlines()
    out, in_list = [], False
    for ln in lines:
        if ln.startswith("# "):
            continue
        if ln.startswith("## "):
            if in_list:
                out.append(r"\end{itemize}")
                in_list = False
            out.append(rf"\section*{{{md_inline(ln[3:])}}}")
            continue
        m = re.match(r"\*\*(E\d+)\. (.+?)\*\*\s*$", ln)
        if m:
            if in_list:
                out.append(r"\end{itemize}")
                in_list = False
            out.append(rf"\paragraph{{{m.group(1)}. {md_inline(m.group(2))}}}\label{{err:{m.group(1)}}}")
            continue
        b = re.match(r"^\s*(?:[-*]|\d+\.)\s+(.*)", ln)
        if b:
            if not in_list:
                out.append(r"\begin{itemize}[leftmargin=*]")
                in_list = True
            out.append(r"\item " + md_inline(b.group(1)))
            continue
        if not ln.strip():
            if in_list:
                out.append(r"\end{itemize}")
                in_list = False
            out.append("")
            continue
        out.append(md_inline(ln))
    if in_list:
        out.append(r"\end{itemize}")
    return "\n".join(out) + "\n"


def log_table(kb):
    import collections
    tot, files, ex = collections.Counter(), collections.Counter(), {}
    for path, cj in kb.execute("SELECT path, counts_json FROM log_file"):
        for k, v in json.loads(cj).items():
            tot[k] += v
            files[k] += 1
            ex.setdefault(k, path)
    n, lines = kb.execute("SELECT COUNT(*), SUM(lines) FROM log_file").fetchone()
    out = [r"\begin{longtable}{p{0.18\linewidth}rrp{0.5\linewidth}}",
           rf"\caption{{Events in {n:,} log files ({lines:,} lines). A line is counted in the first class whose "
           r"pattern it matches.}\\", r"\toprule",
           r"Event class & Lines & Files & Example file \\", r"\midrule", r"\endhead"]
    for k, v in tot.most_common():
        out.append(rf"{tex(k)} & {v:,} & {files[k]:,} & {tt(ex[k].replace('/home/ananyaa/Research/firmware/', ''))} \\")
    out += [r"\bottomrule", r"\end{longtable}"]
    return "\n".join(out) + "\n"


def detector_table(kb):
    out = [r"\begin{longtable}{lrrp{0.45\linewidth}}", r"\toprule",
           r"Flag & Answers & Reviewed & Verdicts of the reviewed sample \\", r"\midrule", r"\endhead"]
    rev = {}
    for flag, verdict, n in kb.execute("""SELECT i.flag, v.verdict, COUNT(*) FROM review_verdict v
                                          JOIN review_item i ON i.item_id=v.item_id GROUP BY 1,2 ORDER BY 3 DESC"""):
        rev.setdefault(flag, []).append((verdict, n))
    for flag, n in kb.execute("SELECT flag, COUNT(*) FROM out_flag GROUP BY flag ORDER BY 2 DESC"):
        r = rev.get(flag, [])
        out.append(rf"{tex(flag)} & {n:,} & {sum(x[1] for x in r) or ''} & "
                   + tex(", ".join(f"{a} {b}" for a, b in r)) + r" \\")
    for kind, n, s_ in kb.execute("SELECT kind, COUNT(*), SUM(n_algos) FROM dup_group GROUP BY kind"):
        r = rev.get("same_answer_diff_algo", []) if kind == "same_answer_diff_algo" else []
        out.append(rf"{tex(kind)} (groups) & {n:,} & {sum(x[1] for x in r) or ''} & "
                   + tex(", ".join(f"{a} {b}" for a, b in r)) + r" \\")
    out += [r"\bottomrule", r"\end{longtable}"]
    return "\n".join(out) + "\n"


def main():
    (GEN / "models").mkdir(parents=True, exist_ok=True)
    units = json.loads((DATA / "units.json").read_text())
    models = json.loads((DATA / "models.json").read_text())
    figs = json.loads((DATA / "figures.json").read_text())
    kb = sqlite3.connect(KB["db"], timeout=300)
    findings = [dict(zip(("id", "scope", "severity", "statement", "evidence", "new_vs_known"), r))
                for r in kb.execute("SELECT id, scope, severity, statement, evidence, new_vs_known FROM finding "
                                    "ORDER BY id")]
    um = defaultdict(list)
    for u in units:
        um[u["model"]].append(u)
    fam_idx = {f: i for i, f in enumerate(RC["family_order"])}
    models.sort(key=lambda m: (fam_idx.get(m["family"], 99), m["label"].lower()))
    part = []
    cur = None
    for m in models:
        if m["family"] != cur:
            cur = m["family"]
            part.append(rf"% ---- {cur} ----")
        d = GEN / "models" / m["family"]
        d.mkdir(parents=True, exist_ok=True)
        (d / f"{m['key']}.tex").write_text(model_chapter(m, um[m["key"]], figs, findings))
        part.append(rf"\input{{gen/models/{m['family']}/{m['key']}}}")
    (GEN / "part2.tex").write_text("\n".join(part) + "\n")
    # findings list (Part V)
    fl = [r"\begin{longtable}{p{0.07\linewidth}p{0.13\linewidth}p{0.08\linewidth}p{0.62\linewidth}}", r"\toprule",
          r"ID & Scope & Severity & Finding and evidence \\", r"\midrule", r"\endhead"]
    for f in findings:
        fl.append(rf"{f['id']} & {tex(f['scope'])} & {f['severity']} & {tex(f['statement'])} "
                  rf"\newline{{\footnotesize\color{{ink2}} Evidence: {tex(f['evidence'])}. "
                  rf"{'Already listed as ' + tex(f['new_vs_known'].split(':', 1)[1]) if f['new_vs_known'].startswith('known') else 'Not in the earlier error list.'}}} \\")
    fl += [r"\bottomrule", r"\end{longtable}"]
    (GEN / "findings.tex").write_text("\n".join(fl) + "\n")
    # coverage proof (appendix)
    cv = [r"\begin{longtable}{lr}", r"\toprule", r"How the file was covered & Files \\", r"\midrule", r"\endhead"]
    for how, n in kb.execute("SELECT how, COUNT(*) FROM coverage GROUP BY how ORDER BY 2 DESC"):
        cv.append(rf"{tex(how)} & {n:,} \\")
    tot = kb.execute("SELECT COUNT(*) FROM coverage").fetchone()[0]
    cv += [r"\midrule", rf"Total & {tot:,} \\", r"\bottomrule", r"\end{longtable}"]
    (GEN / "coverage.tex").write_text("\n".join(cv) + "\n")
    # model overview table (Part I)
    mt = [r"\begin{longtable}{llllrrr}", r"\toprule",
          r"Model & Family & API & Generations & Answers & Errors & Cost (\$) \\", r"\midrule", r"\endhead"]
    for m in models:
        mt.append(rf"\hyperref[ch:{m['key']}]{{{tex(nice(m['label']))}}} & {m['family']} & {tex(', '.join(m['api']))} & "
                  rf"{', '.join(GL[g] for g in RC['gen_order'] if g in m['gens'])} & {m['answers']:,} & "
                  rf"{sum(m['errors'].values()):,} & {m['cost_usd']:.2f} \\")
    mt += [r"\bottomrule", r"\end{longtable}"]
    (GEN / "model_table.tex").write_text("\n".join(mt) + "\n")
    # program list (Part I)
    progs = json.loads((DATA / "programs.json").read_text())
    pt = [r"\begin{longtable}{lll}", r"\toprule", r"Program & Class label & Group \\", r"\midrule", r"\endhead"]
    for p in progs:
        pt.append(rf"{tt(p['algo'])} & {tex(p['ctype'])} & {p['cls']} \\")
    pt += [r"\bottomrule", r"\end{longtable}"]
    (GEN / "programs.tex").write_text("\n".join(pt) + "\n")
    (GEN / "across.tex").write_text(across_tables(units, models))
    (GEN / "errors_e1_e49.tex").write_text(errors_catalogue(RC["errors_md"]))
    (GEN / "logs.tex").write_text(log_table(kb))
    (GEN / "detectors.tex").write_text(detector_table(kb))
    print(f"[render] {len(models)} chapters, {len(findings)} findings")


if __name__ == "__main__":
    main()
