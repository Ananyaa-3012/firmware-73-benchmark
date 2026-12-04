"""Tier 2 preparation: choose every human-readable file for the LLM readers, render it to plain text, and shard it.

Selection (rules in config tier2): docs, notebooks, PDFs, pipeline code and configs in the 73-benchmark-related
folders; excludes vendored tools, caches, raw answer dumps and rendered prompts (those are covered by scripts).
Notebooks: markdown, code and text outputs (images replaced by a placeholder). PDF/DOCX/PPTX: pdftotext / python.
Writes /scratch/ananyaa/f73_kb/text/<sha>.txt, table tier2_file, and shards/shard_NNN.json.
Run after kb_manifest.py:  python code/f73-benchmark/textbook/kb_tier2_prep.py
"""
import json
import re
import sqlite3
import subprocess
import zipfile
from pathlib import Path

import yaml

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
CFG, TC = ALL["kb"], ALL["tier2"]
TEXT = Path(CFG["dir"]) / "text"
SHARDS = Path(CFG["dir"]) / "shards"
EXCL = re.compile(TC["exclude_regex"])
INCL = re.compile(TC["include_regex"])
CFGNAME = re.compile(TC["config_name_regex"], re.IGNORECASE)


def selected(path, ext, size):
    if EXCL.search(path) or not INCL.search(path):
        return False
    if ext in TC["doc_ext"] or ext in TC["code_ext"]:
        return True
    return ext in ("json", "csv") and size <= TC["config_max_bytes"] and bool(CFGNAME.search(Path(path).name))


def render(path, ext):
    p = Path(path)
    if ext == "ipynb":
        nb = json.loads(p.read_text(errors="replace"))
        out = []
        for i, cell in enumerate(nb.get("cells", [])):
            out.append(f"\n### cell {i} [{cell.get('cell_type')}]\n" + "".join(cell.get("source", [])))
            for o in cell.get("outputs", []):
                if "text" in o:
                    out.append("[output]\n" + "".join(o["text"]))
                for mime, val in (o.get("data") or {}).items():
                    if mime.startswith("text/plain"):
                        out.append("[output]\n" + "".join(val))
                    elif mime.startswith("image/"):
                        out.append(f"[image output: {mime}]")
                if o.get("output_type") == "error":
                    out.append(f"[error] {o.get('ename')}: {o.get('evalue')}")
        return "\n".join(out)
    if ext == "pdf":
        r = subprocess.run(["pdftotext", "-layout", path, "-"], capture_output=True, timeout=120)
        return r.stdout.decode(errors="replace")
    if ext in ("docx", "pptx"):
        with zipfile.ZipFile(path) as z:
            xml = " ".join(z.read(n).decode(errors="replace") for n in z.namelist()
                           if n.endswith(".xml") and ("document" in n or "slides/slide" in n))
        return re.sub(r"<[^>]+>", " ", xml)
    return p.read_text(errors="replace")


def main():
    TEXT.mkdir(parents=True, exist_ok=True)
    SHARDS.mkdir(parents=True, exist_ok=True)
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("""DROP TABLE IF EXISTS tier2_file;
      CREATE TABLE tier2_file(path TEXT PRIMARY KEY, sha256 TEXT, ext TEXT, text_path TEXT, chars INTEGER,
                              shard INTEGER, status TEXT);""")
    rows = []
    for path, ext, size, sha in kb.execute("SELECT path, ext, size, sha256 FROM files WHERE note IS NULL"):
        if not selected(path, ext, size):
            continue
        dup = kb.execute("SELECT 1 FROM tier2_file WHERE sha256=?", (sha,)).fetchone()
        if dup:                       # byte-identical copy of a file already selected: read once
            kb.execute("INSERT INTO tier2_file VALUES (?,?,?,?,?,?,?)", (path, sha, ext, None, 0, None, "duplicate"))
            continue
        try:
            txt = render(path, ext)
        except Exception as e:        # noqa: BLE001 - recorded
            kb.execute("INSERT INTO tier2_file VALUES (?,?,?,?,?,?,?)", (path, sha, ext, None, 0, None, f"error:{e}"))
            continue
        tp = TEXT / f"{sha}.txt"
        tp.write_text(f"SOURCE FILE: {path}\n\n{txt}")
        kb.execute("INSERT INTO tier2_file VALUES (?,?,?,?,?,?,?)", (path, sha, ext, str(tp), len(txt), None, "ready"))
        rows.append((path, str(tp), len(txt)))
    # byte-balanced shards; one file larger than the cap is its own shard (the reader pages through it)
    rows.sort(key=lambda r: r[0])
    shards, cur, cur_chars = [], [], 0
    for path, tp, n in rows:
        if cur and cur_chars + n > TC["shard_chars"]:
            shards.append(cur)
            cur, cur_chars = [], 0
        cur.append({"path": path, "text": tp, "chars": n})
        cur_chars += n
    if cur:
        shards.append(cur)
    for i, s in enumerate(shards):
        (SHARDS / f"shard_{i:04d}.json").write_text(json.dumps(s, indent=1))
        kb.executemany("UPDATE tier2_file SET shard=? WHERE path=?", [(i, f["path"]) for f in s])
    kb.commit()
    tot = sum(r[2] for r in rows)
    print(f"[tier2] {len(rows)} files to read, {tot / 1e6:.1f}M chars (~{tot / 4 / 1e6:.1f}M tokens), "
          f"{len(shards)} shards", flush=True)
    for r in kb.execute("SELECT status, COUNT(*) FROM tier2_file GROUP BY status"):
        print("  ", r)


if __name__ == "__main__":
    main()
