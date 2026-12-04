"""Print stored answers from f73.db (read-only) for the prose writers.

  python code/f73-benchmark/textbook/answer.py <model_key> <variant> <gen|untagged|any> <program|any> <confusion|diffusion> [max]
Prints run number, score, label, status and the full raw output of each matching published answer.
"""
import sqlite3
import sys
from pathlib import Path

import yaml

RC = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["report"]
mk, var, gen, algo, L = sys.argv[1:6]
mx = int(sys.argv[6]) if len(sys.argv) > 6 else 5
c = sqlite3.connect(f"file:{RC['f73_db']}?mode=ro&immutable=1", uri=True)
lab = "key_dependence" if L == "confusion" else "diffusion_level"
q = f"""SELECT x.filename, COALESCE(x.input_generation,'untagged'), s.run_num, x.{L}_score, x.{lab}, x.{L}_status,
               x.{L}_error_category, x.{L}_raw_output
        FROM results x JOIN runs r ON r.id=x.run_id LEFT JOIN run_slots s ON s.result_id=x.id AND s.layer='{L}'
        WHERE r.model_key=? AND r.variant=?"""
args = [mk, var]
if gen != "any":
    q += " AND COALESCE(x.input_generation,'untagged')=?"
    args.append(gen)
if algo != "any":
    q += " AND x.filename=?"
    args.append(algo)
q += " ORDER BY x.filename, s.run_num LIMIT ?"
args.append(mx)
for f, g, run, sc, lb, st, ec, raw in c.execute(q, args):
    print(f"===== {f} | {g} | run {run} | score {sc} | {lb} | {st} {ec or ''}")
    print(raw or "(no raw output)")
