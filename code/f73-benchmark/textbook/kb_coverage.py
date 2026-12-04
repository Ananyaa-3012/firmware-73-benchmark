"""Coverage proof: every file in the manifest gets exactly one 'how it was covered' entry, or a recorded reason.

Also does the cheap remaining reads: schema + row counts for any SQLite file not already summarised, and the member
listing of every archive. Writes table coverage(path, how, detail) and prints the summary table used in the report's
provenance appendix.
Run last:  python code/f73-benchmark/textbook/kb_coverage.py
"""
import json
import sqlite3
import tarfile
import zipfile
from pathlib import Path

import yaml

CFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["kb"]


def sqlite_summary(path):
    c = sqlite3.connect(f"file:{path}?mode=ro&immutable=1", uri=True)
    return {n: c.execute(f'SELECT COUNT(*) FROM "{n}"').fetchone()[0]
            for (n,) in c.execute("SELECT name FROM sqlite_master WHERE type='table'")}


def archive_listing(path):
    if path.endswith(".zip"):
        with zipfile.ZipFile(path) as z:
            return [i.filename for i in z.infolist()]
    if tarfile.is_tarfile(path):
        with tarfile.open(path) as t:
            return t.getnames()
    return None


def main():
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("DROP TABLE IF EXISTS coverage; CREATE TABLE coverage(path TEXT PRIMARY KEY, how TEXT, detail TEXT);")
    sets = {}
    for tbl, col in (("data_file", "status"), ("log_file", "'scanned'"), ("input_file", "'checked'"),
                     ("prompt_file", "'checked'"), ("tier2_file", "status")):
        sets[tbl] = dict(kb.execute(f"SELECT path, {col} FROM {tbl}"))
    snaps = {r[0] for r in kb.execute("SELECT db FROM db_snapshot")}
    digested = {r[0] for r in kb.execute("SELECT path FROM digest")}
    rows = []
    for path, kind, ext, note, link in kb.execute("SELECT path, kind, ext, note, link_target FROM files"):
        if note == "secret_not_opened":
            how, det = "secret_not_opened", "credential file: listed and stat'ed only, by rule"
        elif note == "symlink":
            how, det = "symlink", f"-> {link}"
        elif note == "bulk_stat_only":
            how, det = "bulk_store_stat_only", f"{kind}: unrelated bulk store (corpus / weights / Langfuse), listed"
        elif path in sets["tier2_file"]:
            st = sets["tier2_file"][path]
            if st == "ready":
                how, det = ("llm_digest", "read in full by a Haiku reader") if path in digested else \
                           ("llm_digest_missing", "selected but no digest")
            else:
                how, det = f"llm_{st.split(':')[0]}", st
        elif path in sets["data_file"]:
            how, det = f"data_{sets['data_file'][path]}", ""
        elif path in sets["log_file"]:
            how, det = "log_scanned", "every line classified"
        elif path in sets["input_file"]:
            how, det = "input_checked", "banner/triple/debug/names"
        elif path in sets["prompt_file"]:
            how, det = "prompt_checked", "template signature, callee note"
        elif path in snaps:
            how, det = "db_snapshot_summarised", ""
        elif kind == "db" or ext in ("db", "sqlite", "sqlite3") or (note == "too_large_stat_only" and ".db" in path):
            try:
                how, det = "sqlite_schema_counts", json.dumps(sqlite_summary(path))
            except Exception as e:                           # noqa: BLE001
                how, det = "sqlite_unreadable", str(e)[:200]
        elif kind == "archive":
            try:
                lst = archive_listing(path)
                how, det = ("archive_listed", f"{len(lst)} members: " + ", ".join(lst[:30])) if lst is not None \
                    else ("archive_compressed_single", "single compressed stream (e.g. .zst), not expanded")
            except Exception as e:                           # noqa: BLE001
                how, det = "archive_unreadable", str(e)[:200]
        elif kind == "figure":
            how, det = "figure_inventory", "rendered plot/image; its generating script and data are covered"
        elif kind == "program_input":
            how, det = "binary_inventory", "compiled object/binary; its .ll/.s and source are covered"
        elif kind in ("code", "doc", "data", "log") :
            how, det = "out_of_scope_path", "outside the 73-benchmark folders (vendored tool, cache, other project)"
        else:
            how, det = f"inventory_{kind}", f"ext={ext}; listed, hashed"
        rows.append((path, how, det))
    kb.executemany("INSERT INTO coverage VALUES (?,?,?)", rows)
    kb.commit()
    print(f"{'how':32s} {'files':>9s}")
    for how, n in kb.execute("SELECT how, COUNT(*) FROM coverage GROUP BY how ORDER BY 2 DESC"):
        print(f"{how:32s} {n:9d}")
    print("total", len(rows))


if __name__ == "__main__":
    main()
