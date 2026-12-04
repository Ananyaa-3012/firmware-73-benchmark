"""Verified findings ledger for the report: each row is a fact checked against the data, with the query or file that
proves it. Add with:  python code/f73-benchmark/textbook/kb_findings.py add <id> <scope> <severity> "<statement>" "<evidence>"
List with:            python code/f73-benchmark/textbook/kb_findings.py list
scope: model key, 'gen:<tag>', 'program:<name>', 'pipeline', 'timeline' ...  severity: high|medium|low|info
"""
import sqlite3
import sys
from pathlib import Path

import yaml

CFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["kb"]
c = sqlite3.connect(CFG["db"], timeout=300)
c.execute("""CREATE TABLE IF NOT EXISTS finding(id TEXT PRIMARY KEY, scope TEXT, severity TEXT, statement TEXT,
             evidence TEXT, new_vs_known TEXT DEFAULT 'new', added TEXT DEFAULT CURRENT_TIMESTAMP)""")
if sys.argv[1] == "add":
    c.execute("INSERT OR REPLACE INTO finding(id, scope, severity, statement, evidence, new_vs_known) "
              "VALUES (?,?,?,?,?,?)", (*sys.argv[2:7], sys.argv[7] if len(sys.argv) > 7 else "new"))
    c.commit()
else:
    for r in c.execute("SELECT id, scope, severity, new_vs_known, statement FROM finding ORDER BY id"):
        print(r)
