"""Flag every number in the model-chapter prose that does not appear in that model's data (read-only).

  python code/f73-benchmark/textbook/check_numbers.py            -> writes <out_data>/number_check.jsonl and prints counts

A number is "found" when it matches, at its printed precision, a value in: the model's generated chapter
(gen/models/*/<model>.tex), the unit CSVs (mean/std/min/max/count), or any stored score of that model on the same
variant and generation (any variant/generation for intro.tex and summary.tex). Integers <= 10, years and numbers
inside verified quote boxes are skipped. Unmatched numbers are not necessarily wrong (they may be derived, e.g. a
difference); they are the list a reviewer must check by hand.
"""
import csv
import json
import re
import sqlite3
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[3]
RC = yaml.safe_load((ROOT / "code" / "f73-benchmark" / "config" / "f73_textbook.yaml").read_text())["report"]
OV = ROOT / RC["overleaf_dir"]
DATA = ROOT / RC["out_data"]
NUM = re.compile(r"(?<![\w.\\])(\d{1,3}(?:,\d{3})+|\d+(?:\.\d+)?)(?![\w])")
BOX = re.compile(r"\\begin\{mquote\}.*?\\end\{mquote\}", re.S)


def nums(text):
    out = []
    for m in NUM.finditer(text):
        s = m.group(1).replace(",", "")
        try:
            out.append((m.group(1), float(s), len(s.split(".")[1]) if "." in s else 0, m.start()))
        except ValueError:
            pass
    return out


def found(v, dec, pool):
    if dec == 0:
        return v in pool["int"]
    tol = 0.5 * 10 ** -dec + 1e-9
    return any(abs(v - p) <= tol for p in pool["flt"])


def add(pool, v):
    if v is None:
        return
    v = float(v)
    pool["flt"].add(v)
    if v == int(v):
        pool["int"].add(v)
    for k in (1, 100):  # percentages written either way
        pool["flt"].add(v * k)


def main():
    con = sqlite3.connect(f"file:{RC['f73_db']}?mode=ro&immutable=1", uri=True)
    chapters = {p.stem: p.read_text() for p in (OV / "gen" / "models").rglob("*.tex")}
    out, tot, bad = [], 0, 0
    for mdir in sorted(p for p in (OV / "prose").iterdir() if p.is_dir()):
        mk = mdir.name
        base = {"flt": set(), "int": set()}
        for _, v, _, _ in nums(chapters.get(mk, "")):
            add(base, v)
        for f in sorted(mdir.glob("*.tex")):
            pool = {"flt": set(base["flt"]), "int": set(base["int"])}
            if "__" in f.stem:
                var, gen = f.stem.split("__")
                globs = [f"{mk}__{var}__{gen}__*.csv"]
                q, a = ("SELECT x.confusion_score, x.diffusion_score FROM results x JOIN runs r ON r.id=x.run_id "
                        "WHERE r.model_key=? AND r.variant=? AND COALESCE(x.input_generation,'untagged')=?",
                        (mk, var, gen))
            else:
                globs = [f"{mk}__*.csv"]
                q, a = ("SELECT x.confusion_score, x.diffusion_score FROM results x JOIN runs r ON r.id=x.run_id "
                        "WHERE r.model_key=?", (mk,))
            for g in globs:
                for c in (DATA / "units").glob(g):
                    for row in csv.DictReader(c.open()):
                        for k in ("mean", "std", "min", "max", "count"):
                            if row.get(k):
                                add(pool, row[k])
            for cs, ds in con.execute(q, a):
                add(pool, cs)
                add(pool, ds)
            text = BOX.sub(" ", f.read_text())
            for raw, v, dec, pos in nums(text):
                if dec == 0 and (v <= 10 or 1990 <= v <= 2030):
                    continue
                tot += 1
                if not found(v, dec, pool):
                    bad += 1
                    s = max(0, text.rfind(".", 0, pos) + 1)
                    e = text.find(".", pos + len(raw) + 1)
                    out.append({"file": f"{mk}/{f.name}", "number": raw,
                                "sentence": " ".join(text[s:e + 1 if e > 0 else None].split())[:400]})
    (DATA / "number_check.jsonl").write_text("".join(json.dumps(r) + "\n" for r in out))
    print(f"[numbers] checked {tot}, not found in data {bad} -> {DATA / 'number_check.jsonl'}")


if __name__ == "__main__":
    main()
