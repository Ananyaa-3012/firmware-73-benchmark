"""Tier 1, logs: read every log-kind file in the manifest to the end and record each event line.

Tables: log_file (one row per file: lines, bytes, first/last timestamp, counts per class),
        log_event (one row per matching line: file, line number, class, timestamp, text).
Run after kb_manifest.py:  python code/f73-benchmark/textbook/kb_logs.py
"""
import json
import re
import sqlite3
from collections import Counter
from multiprocessing import Pool
from pathlib import Path

import yaml

CFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["kb"]
LOGCFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["logs"]
CLASSES = [(name, re.compile(rx, re.IGNORECASE)) for name, rx in LOGCFG["classes"].items()]
TS = re.compile(r"(20\d\d-\d\d-\d\d[ T]\d\d:\d\d:\d\d)")


def scan(path):
    counts, events, n, first, last = Counter(), [], 0, None, None
    try:
        with open(path, errors="replace") as f:
            for n, line in enumerate(f, 1):
                m = TS.search(line)
                if m:
                    first = first or m.group(1)
                    last = m.group(1)
                for name, rx in CLASSES:
                    if rx.search(line):
                        counts[name] += 1
                        if len(events) < LOGCFG["max_events_per_file"]:
                            events.append((path, n, name, m.group(1) if m else None, line.rstrip()[:600]))
                        break
    except OSError as e:
        return path, 0, None, None, {"_read_error": str(e)}, []
    return path, n, first, last, dict(counts), events


def main():
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("""
    CREATE TABLE IF NOT EXISTS log_file(path TEXT PRIMARY KEY, lines INTEGER, first_ts TEXT, last_ts TEXT,
                                        counts_json TEXT, events_capped INTEGER);
    CREATE TABLE IF NOT EXISTS log_event(path TEXT, line INTEGER, class TEXT, ts TEXT, text TEXT);
    CREATE INDEX IF NOT EXISTS ix_log_event_class ON log_event(class);""")
    done = {r[0] for r in kb.execute("SELECT path FROM log_file")}
    paths = [r[0] for r in kb.execute(
        "SELECT path FROM files WHERE kind='log' AND (note IS NULL OR note NOT LIKE 'secret%')") if r[0] not in done]
    print(f"[logs] {len(paths)} log files", flush=True)
    with Pool(CFG["workers"]) as pool:
        for i, (p, n, a, b, counts, events) in enumerate(pool.imap_unordered(scan, paths, chunksize=16), 1):
            capped = int(sum(counts.values()) > len(events))
            kb.execute("INSERT OR REPLACE INTO log_file VALUES (?,?,?,?,?,?)", (p, n, a, b, json.dumps(counts), capped))
            kb.executemany("INSERT INTO log_event VALUES (?,?,?,?,?)", events)
            if i % 500 == 0:
                kb.commit()
                print(f"[logs] {i}/{len(paths)}", flush=True)
    kb.commit()
    print("[logs] done", flush=True)


if __name__ == "__main__":
    main()
