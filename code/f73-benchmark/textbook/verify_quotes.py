"""Check every mquote box in prose/<model>/*.tex against that model's stored raw answers in f73.db.

A quote is split at [...] ellipses; every piece of 12+ characters must occur verbatim (after undoing LaTeX escapes
and collapsing whitespace) in at least one raw output of the model. Prints failures; with --strip, removes failing
mquote boxes from the files (and records them in prose/_removed_quotes.txt).
Run:  python code/f73-benchmark/textbook/verify_quotes.py [--strip]
"""
import re
import sqlite3
import sys
from pathlib import Path

import yaml

RC = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["report"]
PROSE = Path(RC["overleaf_dir"]) / "prose"
ARG = r"\{(?:[^{}]|\{[^{}]*\})*\}"
BOX = re.compile(r"\\begin\{mquote\}" + ARG + ARG + ARG + r"(.*?)\\end\{mquote\}", re.S)
UNESC = [(r"\textbackslash{}", "\\"), (r"\textasciicircum{}", "^"), (r"\_", "_"), (r"\&", "&"), (r"\%", "%"), (r"\$", "$"), (r"\#", "#"),
         (r"\{", "{"), (r"\}", "}"), (r"\textasciitilde{}", "~"), (r"\^{}", "^"), ("``", '"'), ("''", '"'),
         (r"\allowbreak{}", ""), (r"\textless{}", "<"), (r"\textgreater{}", ">"), ("---", "-"), ("--", "-")]


def norm(s):
    for a, b in UNESC:
        s = s.replace(a, b)
    s = re.sub("[\u2010\u2011\u2012\u2013\u2212]", "-", s)
    s = s.replace("\u201c", '"').replace("\u201d", '"').replace("\u2019", "'").replace("\u2018", "'")
    s = re.sub(r"\\[a-zA-Z]+\{([^}]*)\}", r"\1", s)
    return re.sub(r"\s+", " ", s).strip().strip('"').strip()


def main(strip=False):
    con = sqlite3.connect(f"file:{RC['f73_db']}?mode=ro&immutable=1", uri=True)
    bad_total = ok_total = 0
    removed = []
    for mdir in sorted(p for p in PROSE.iterdir() if p.is_dir()):
        mk = mdir.name
        raws = [norm(r[0]) for r in con.execute(
            """SELECT x.confusion_raw_output FROM results x JOIN runs r ON r.id=x.run_id WHERE r.model_key=?
               AND x.confusion_raw_output IS NOT NULL UNION ALL
               SELECT x.diffusion_raw_output FROM results x JOIN runs r ON r.id=x.run_id WHERE r.model_key=?
               AND x.diffusion_raw_output IS NOT NULL""", (mk, mk))]
        blob = "\n".join(raws)
        for f in sorted(mdir.glob("*.tex")):
            txt = f.read_text()
            new = txt
            for m in BOX.finditer(txt):
                pieces = [norm(p) for p in re.split(r"\[\s*(?:\.\.\.|\\dots\{?\}?|…)\s*\]|\.\.\.|\\dots\{\}|…",
                                                     m.group(1))]
                pieces = [p for p in pieces if len(p) >= 12]
                ok = bool(pieces) and all(p in blob for p in pieces)
                if ok:
                    ok_total += 1
                else:
                    bad_total += 1
                    print(f"FAIL {f.relative_to(PROSE)}: {m.group(1).strip()[:160]}")
                    if strip:
                        new = new.replace(m.group(0), "")
                        removed.append(f"{f.relative_to(PROSE)}\n{m.group(0)}\n")
            if strip and new != txt:
                f.write_text(new)
    if strip and removed:
        with open(PROSE / "_removed_quotes.txt", "a") as fh:
            fh.write("\n".join(removed))
    print(f"[quotes] ok {ok_total}, failed {bad_total}")


if __name__ == "__main__":
    main("--strip" in sys.argv)
