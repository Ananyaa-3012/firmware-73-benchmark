"""Tier 1, prompt integrity: scan every distinct stored request body for unfilled template placeholders
({UPPER_CASE}), an unknown entry point, and an empty or near-empty code block.
Table prompt_integrity(sha, placeholders, entry_unknown, code_chars, empty_code). Join to prompt_req on sha.
Run: python code/f73-benchmark/textbook/kb_prompt_integrity.py
"""
import json
import re
import sqlite3
from pathlib import Path

import yaml
import zstandard

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
PI = ALL["prompt_integrity"]
PH = re.compile(PI["placeholder_regex"])
CODE_START = re.compile(PI["code_start_regex"], re.M)
CODE_END = re.compile(PI["code_end_regex"], re.M)


def user_text(body):
    try:
        j = json.loads(body)
    except ValueError:
        return body
    inner = j.get("body", j)
    out = []
    for m in inner.get("messages") or j.get("messages") or []:
        c = m.get("content")
        if isinstance(c, list):
            c = "\n".join(x.get("text", "") for x in c if isinstance(x, dict))
        if m.get("role") == "user" and c:
            out.append(c)
    return "\n".join(out)


def main():
    kb = sqlite3.connect(ALL["kb"]["db"], timeout=300)
    kb.executescript("""DROP TABLE IF EXISTS prompt_integrity;
      CREATE TABLE prompt_integrity(sha TEXT PRIMARY KEY, placeholders TEXT, entry_unknown INTEGER, code_chars INTEGER,
                                    empty_code INTEGER);""")
    src = sqlite3.connect(f"file:{ALL['detect']['f73_db']}?mode=ro&immutable=1", uri=True)
    dz = zstandard.ZstdDecompressor()
    shas = [r[0] for r in kb.execute("SELECT DISTINCT sha FROM prompt_req")]
    rows = []
    for sha in shas:
        z = src.execute("SELECT z FROM api_bodies WHERE sha=?", (sha,)).fetchone()
        if not z:
            continue
        t = user_text(dz.decompress(z[0]).decode(errors="replace"))
        ph = sorted(set(PH.findall(t)) - set(PI["allowed_placeholders"]))
        s, e = CODE_START.search(t), CODE_END.search(t)
        code = t[s.end(): e.start()] if s and e and e.start() > s.end() else t[s.end():] if s else ""
        code = re.sub(PI["code_strip_regex"], "", code, flags=re.M)
        n = len(code.strip())
        rows.append((sha, ",".join(ph), int(bool(re.search(PI["entry_unknown_regex"], t))), n,
                     int(n < PI["empty_code_chars"])))
    kb.executemany("INSERT INTO prompt_integrity VALUES (?,?,?,?,?)", rows)
    kb.commit()
    print(f"[integrity] {len(rows)} bodies")
    for r in kb.execute("SELECT placeholders, entry_unknown, empty_code, COUNT(*) FROM prompt_integrity "
                        "WHERE placeholders!='' OR entry_unknown=1 OR empty_code=1 GROUP BY 1,2,3 ORDER BY 4 DESC"):
        print("  ", r)


if __name__ == "__main__":
    main()
