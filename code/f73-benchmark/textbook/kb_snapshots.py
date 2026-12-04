"""Tier 1, databases: summarise every snapshot of the experiment DBs so consecutive snapshots can be diffed.

For each DB (opened read-only, immutable): table row counts, and per (model, variant, run) cell the number of results,
done/error/pending per layer, first/last timestamps and a score fingerprint (sum and count of scores).
Old-schema DBs (Firmware_73_Benchmark firmware_experiments*) use runs.run_num; f73.db uses run_slots.
Run: python code/f73-benchmark/textbook/kb_snapshots.py
"""
import glob
import os
import re
import sqlite3
import time
from pathlib import Path

import yaml

CFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["kb"]

OLD = sorted(glob.glob("/scratch/ananyaa/Firmware_73_Benchmark_db_backups/firmware_experiments*")
             + glob.glob("/scratch/ananyaa/db/Firmware_73_Benchmark/firmware_experiments*"))
OLD = [p for p in OLD if not p.endswith(("-shm", "-wal"))]
NEW = ["/scratch/ananyaa/f73_db_backups/f73_before_claude_cli_2026-10-24.db",
       "/scratch/ananyaa/db/firmware-73-benchmark/f73.db"]

OLD_Q = """SELECT r.model_key, r.variant, r.run_num, COUNT(*),
  SUM(x.confusion_status='done'), SUM(x.confusion_status='error'), SUM(x.confusion_status NOT IN ('done','error')),
  SUM(x.diffusion_status='done'), SUM(x.diffusion_status='error'), SUM(x.diffusion_status NOT IN ('done','error')),
  MIN(x.confusion_started_at), MAX(x.confusion_completed_at), MAX(x.diffusion_completed_at),
  ROUND(SUM(x.confusion_score),4), COUNT(x.confusion_score), ROUND(SUM(x.diffusion_score),4), COUNT(x.diffusion_score),
  COUNT(DISTINCT x.filename)
FROM results x JOIN runs r ON r.id = x.run_id GROUP BY 1,2,3"""

NEW_Q = """SELECT r.model_key, r.variant, s.run_num, s.layer, COUNT(*),
  SUM(CASE s.layer WHEN 'confusion' THEN x.confusion_status='done' ELSE x.diffusion_status='done' END),
  SUM(CASE s.layer WHEN 'confusion' THEN x.confusion_status='error' ELSE x.diffusion_status='error' END),
  MIN(CASE s.layer WHEN 'confusion' THEN x.confusion_started_at ELSE x.diffusion_started_at END),
  MAX(CASE s.layer WHEN 'confusion' THEN x.confusion_completed_at ELSE x.diffusion_completed_at END),
  ROUND(SUM(CASE s.layer WHEN 'confusion' THEN x.confusion_score ELSE x.diffusion_score END),4),
  COUNT(CASE s.layer WHEN 'confusion' THEN x.confusion_score ELSE x.diffusion_score END),
  GROUP_CONCAT(DISTINCT x.input_generation), COUNT(DISTINCT x.filename)
FROM run_slots s JOIN results x ON x.id = s.result_id JOIN runs r ON r.id = x.run_id GROUP BY 1,2,3,4"""


def snap_date(path):
    m = re.search(r"(20\d{6})_?(\d{6})?", os.path.basename(path))
    return f"{m.group(1)}_{m.group(2) or ''}" if m else time.strftime("%Y%m%d_%H%M%S",
                                                                       time.localtime(os.path.getmtime(path)))


def main():
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("""
    CREATE TABLE IF NOT EXISTS db_snapshot(db TEXT PRIMARY KEY, schema TEXT, snap TEXT, bytes INTEGER, mtime REAL,
                                           tables_json TEXT, note TEXT);
    CREATE TABLE IF NOT EXISTS snap_old_cell(db TEXT, model_key TEXT, variant TEXT, run_num INTEGER, n INTEGER,
      c_done INTEGER, c_err INTEGER, c_other INTEGER, d_done INTEGER, d_err INTEGER, d_other INTEGER,
      first_start TEXT, last_c TEXT, last_d TEXT, c_sum REAL, c_n INTEGER, d_sum REAL, d_n INTEGER, n_algo INTEGER);
    CREATE TABLE IF NOT EXISTS snap_new_cell(db TEXT, model_key TEXT, variant TEXT, run_num INTEGER, layer TEXT,
      n INTEGER, done INTEGER, err INTEGER, first_start TEXT, last_done TEXT, s_sum REAL, s_n INTEGER, gens TEXT,
      n_algo INTEGER);""")
    done = {r[0] for r in kb.execute("SELECT db FROM db_snapshot")}
    import json
    for path, schema in [(p, "old") for p in OLD] + [(p, "new") for p in NEW]:
        if path in done:
            continue
        t0 = time.time()
        try:
            c = sqlite3.connect(f"file:{path}?mode=ro&immutable=1", uri=True)
            tables = {n: c.execute(f'SELECT COUNT(*) FROM "{n}"').fetchone()[0]
                      for (n,) in c.execute("SELECT name FROM sqlite_master WHERE type='table'")}
            if schema == "old":
                rows = c.execute(OLD_Q).fetchall()
                kb.executemany(f"INSERT INTO snap_old_cell VALUES ({','.join('?' * 19)})", [(path,) + r for r in rows])
            else:
                rows = c.execute(NEW_Q).fetchall()
                kb.executemany(f"INSERT INTO snap_new_cell VALUES ({','.join('?' * 14)})", [(path,) + r for r in rows])
            note = f"{len(rows)} cells in {time.time() - t0:.0f}s"
        except Exception as e:                               # noqa: BLE001 - recorded, never silently skipped
            tables, note = {}, f"error: {e}"
        kb.execute("INSERT INTO db_snapshot VALUES (?,?,?,?,?,?,?)",
                   (path, schema, snap_date(path), os.path.getsize(path), os.path.getmtime(path),
                    json.dumps(tables), note))
        kb.commit()
        print(f"[snap] {os.path.basename(path)}: {note}", flush=True)


if __name__ == "__main__":
    main()
