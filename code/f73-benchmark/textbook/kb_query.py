"""Query the knowledge base.

  python code/f73-benchmark/textbook/kb_query.py load                 load Tier-2 digests (digests/*.jsonl) into table digest
  python code/f73-benchmark/textbook/kb_query.py file <path-part>     everything known about matching files
  python code/f73-benchmark/textbook/kb_query.py search <term> [n]    term in digests (summary/anomalies/dates/...) and paths
  python code/f73-benchmark/textbook/kb_query.py sql "<select ...>"   raw SQL on the KB
"""
import glob
import json
import sqlite3
import sys
from pathlib import Path

import yaml

CFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["kb"]


def con():
    c = sqlite3.connect(CFG["db"], timeout=300)
    c.execute("CREATE TABLE IF NOT EXISTS digest(path TEXT PRIMARY KEY, shard TEXT, rec TEXT)")
    return c


def load():
    c = con()
    n = bad = 0
    for f in sorted(glob.glob(str(Path(CFG["dir"]) / "digests" / "*.jsonl"))):
        for line in Path(f).read_text(errors="replace").splitlines():
            if not line.strip():
                continue
            try:
                rec = json.loads(line)
                c.execute("INSERT OR REPLACE INTO digest VALUES (?,?,?)", (rec["path"], Path(f).stem, line))
                n += 1
            except (ValueError, KeyError):
                bad += 1
    # byte-identical duplicates share the digest of the copy that was read
    c.commit()
    print(f"loaded {n} digests ({bad} unparseable lines)")


def show_file(part):
    c = con()
    for (path,) in c.execute("SELECT path FROM files WHERE path LIKE ? LIMIT 20", (f"%{part}%",)).fetchall():
        print("=" * 100, "\n", path)
        for tbl in ("files", "tier2_file", "data_file", "log_file", "input_file", "prompt_file"):
            try:
                row = c.execute(f"SELECT * FROM {tbl} WHERE path=?", (path,)).fetchone()
            except sqlite3.OperationalError:
                continue
            if row:
                cols = [d[0] for d in c.execute(f"SELECT * FROM {tbl} LIMIT 0").description]
                print(f"[{tbl}]", {k: v for k, v in zip(cols, row) if v not in (None, "")})
        sha = c.execute("SELECT sha256 FROM files WHERE path=?", (path,)).fetchone()[0]
        d = c.execute("SELECT d.rec FROM digest d JOIN tier2_file t ON t.path=d.path WHERE t.sha256=? LIMIT 1",
                      (sha,)).fetchone()
        if d:
            print("[digest]", json.dumps(json.loads(d[0]), indent=1)[:6000])
        for r in c.execute("SELECT line, class, ts, text FROM log_event WHERE path=? LIMIT 15", (path,)):
            print("[log_event]", r)


def search(term, n=40):
    c = con()
    for path, rec in c.execute("SELECT path, rec FROM digest WHERE rec LIKE ? LIMIT ?", (f"%{term}%", n)):
        j = json.loads(rec)
        hits = [f"{k}: {json.dumps(v)[:300]}" for k, v in j.items() if term.lower() in json.dumps(v).lower()]
        print(f"- {path}\n    " + "\n    ".join(hits[:4]))
    for (p,) in c.execute("SELECT path FROM files WHERE path LIKE ? AND kind!='corpus' LIMIT ?", (f"%{term}%", n)):
        print("  path:", p)


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "load":
        load()
    elif cmd == "file":
        show_file(sys.argv[2])
    elif cmd == "search":
        search(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 40)
    elif cmd == "sql":
        for row in con().execute(sys.argv[2]):
            print(row)
    else:
        print(__doc__)
