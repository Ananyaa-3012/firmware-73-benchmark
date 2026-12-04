"""Tier 0 of the knowledge base: one row per file under the configured roots.

Records path, size, mtime, extension, kind, sha256 and which 73-benchmark keywords the file mentions.
Read-only on every root. Secrets are stat'ed only, never opened.

Run: python -m code.f73_textbook.kb_manifest   (from the project root)  or  python code/f73-benchmark/textbook/kb_manifest.py
"""
import csv
import hashlib
import json
import os
import re
import sqlite3
import sys
import time
from multiprocessing import Pool
from pathlib import Path

import yaml

CFG_PATH = Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml"
CFG = yaml.safe_load(CFG_PATH.read_text())["kb"]

TEXT_EXT = {"md", "txt", "py", "sh", "json", "jsonl", "csv", "tsv", "log", "stderr", "stdout", "ll", "s", "c", "h",
            "cpp", "hpp", "tex", "bib", "yaml", "yml", "toml", "cfg", "ini", "ipynb", "html", "js", "ts", "tsx", "css",
            "sql", "xml", "svg", "out", "err", "rst", "lock", "gitignore", "mk", "makefile", "dockerfile", "r", "conf",
            "env_example", "j2", "jinja", "tmpl", "template", ""}
KIND_BY_EXT = {
    "doc": {"md", "txt", "tex", "bib", "rst", "pdf", "docx", "pptx", "html", "ipynb"},
    "code": {"py", "sh", "js", "ts", "tsx", "css", "sql", "mk", "c", "h", "cpp", "hpp", "j2", "toml", "cfg", "ini",
             "yaml", "yml", "lock", "r"},
    "data": {"json", "jsonl", "csv", "tsv", "xlsx", "xls", "parquet", "pkl", "pickle", "npy", "npz", "feather"},
    "db": {"db", "sqlite", "sqlite3", "duckdb", "db-wal", "db-shm"},
    "log": {"log", "stderr", "stdout", "out", "err"},
    "program_input": {"ll", "s", "bc", "o", "elf", "bin"},
    "figure": {"png", "jpg", "jpeg", "svg", "gif", "eps"},
    "archive": {"zip", "gz", "tgz", "tar", "xz", "bz2", "7z", "zst"},
    "model_weights": {"gguf", "safetensors", "pt", "pth", "onnx"},
}
EXT_KIND = {e: k for k, exts in KIND_BY_EXT.items() for e in exts}


def keywords():
    algo = json.loads(Path(CFG["algo_map"]).read_text())["73_benchmark"]
    kws = {a for a in algo if len(a) >= CFG["min_keyword_len"]}
    with open(CFG["model_aliases"]) as f:
        for row in csv.DictReader(f):
            kws.add(row["model_key"])
            kws.update(a for a in row["alias"].split("|") if len(a) >= CFG["min_keyword_len"])
    kws.update(CFG["extra_keywords"])
    return sorted(kws, key=len, reverse=True)


KW = keywords()
KW_SET = {k.lower() for k in KW}
TOKEN_RE = re.compile(r"[a-z0-9_./:\-]+")


def keyword_hits(txt: str) -> dict:
    """Count keyword occurrences: whole tokens, plus their '_' / '/' separated parts (linear time)."""
    found = {}
    for tok in TOKEN_RE.findall(txt.lower()):
        cands = {tok}
        if len(tok) > 4:
            cands.update(re.split(r"[_/]", tok))
        for c in cands & KW_SET:
            found[c] = found.get(c, 0) + 1
    return found


def is_secret(p: Path) -> bool:
    return (p.name in CFG["never_read_names"] or any(p.name.startswith(x) for x in CFG["never_read_prefixes"])
            or any(part in CFG["never_read_dirs"] for part in p.parts) or p.name.endswith(".env"))


def ext_of(p: Path) -> str:
    n = p.name.lower()
    if n in ("makefile", "dockerfile"):
        return n
    return n.rsplit(".", 1)[-1] if "." in n else ""


def kind_of(path: str, ext: str) -> str:
    low = path.lower()
    if "/firmware_corpus/" in low or "/malware_corpus/" in low or "/firmware_3k_dataset/" in low:
        return "corpus"
    if "/langfuse/" in low and not low.endswith((".py", ".md", ".yaml", ".yml")):
        return "langfuse_store"
    if "/hf_cache/" in low or "/ollama/" in low:
        return "model_weights"
    return EXT_KIND.get(ext, "other")


def process(path: str):
    p = Path(path)
    try:
        st = p.lstat()
    except OSError as e:
        return (path, None, None, ext_of(p), "unreadable", None, None, None, f"stat:{e.errno}")
    ext = ext_of(p)
    kind = kind_of(path, ext)
    if p.is_symlink():
        return (path, st.st_size, st.st_mtime, ext, kind, None, None, os.readlink(path), "symlink")
    if is_secret(p):
        return (path, st.st_size, st.st_mtime, ext, "secret", None, None, None, "secret_not_opened")
    sha, kw_hits, note = None, None, None
    if kind in CFG["stat_only_kinds"]:
        return (path, st.st_size, st.st_mtime, ext, kind, None, None, None, "bulk_stat_only")
    try:
        if st.st_size <= CFG["hash_max_bytes"]:
            h = hashlib.sha256()
            head = b""
            with open(path, "rb") as f:
                while chunk := f.read(1 << 20):
                    if not head:
                        head = chunk[:4096]
                    h.update(chunk)
            sha = h.hexdigest()
            textish = ext in TEXT_EXT and b"\x00" not in head
            if textish and st.st_size <= CFG["grep_max_bytes"] and kind not in ("corpus", "model_weights"):
                txt = Path(path).read_text(errors="replace")
                found = keyword_hits(txt)
                kw_hits = json.dumps(found, sort_keys=True) if found else ""
        else:
            note = "too_large_stat_only"
    except OSError as e:
        note = f"read:{e.errno}"
    return (path, st.st_size, st.st_mtime, ext, kind, sha, kw_hits, None, note)


def walk(roots, skip):
    seen = set()
    for root in roots:
        stack = [root]
        while stack:
            d = stack.pop()
            try:
                with os.scandir(d) as it:
                    for e in it:
                        if e.is_dir(follow_symlinks=False):
                            if e.name not in skip:
                                stack.append(e.path)
                        else:
                            rp = e.path
                            if rp not in seen:
                                seen.add(rp)
                                yield rp
            except OSError as ex:
                yield f"__DIRERR__{d}:{ex.errno}"


def main():
    kb_dir = Path(CFG["dir"])
    kb_dir.mkdir(parents=True, exist_ok=True)
    con = sqlite3.connect(CFG["db"])
    con.execute("""CREATE TABLE IF NOT EXISTS files(path TEXT PRIMARY KEY, size INTEGER, mtime REAL, ext TEXT,
                   kind TEXT, sha256 TEXT, kw_hits TEXT, link_target TEXT, note TEXT, root TEXT)""")
    con.execute("CREATE TABLE IF NOT EXISTS dir_errors(path TEXT, err TEXT)")
    done = {r[0] for r in con.execute("SELECT path FROM files")}
    roots = CFG["roots"]
    skip = set(CFG["skip_dirs"])
    todo = []
    for p in walk(roots, skip):
        if p.startswith("__DIRERR__"):
            d, err = p[10:].rsplit(":", 1)
            con.execute("INSERT INTO dir_errors VALUES (?,?)", (d, err))
        elif p not in done:
            todo.append(p)
    con.commit()
    print(f"[manifest] {len(done)} already done, {len(todo)} to process", flush=True)
    t0, n = time.time(), 0
    with Pool(CFG["workers"]) as pool:
        batch = []
        for row in pool.imap_unordered(process, todo, chunksize=64):
            root = next((r for r in roots if row[0].startswith(r)), "")
            batch.append(row + (root,))
            n += 1
            if len(batch) >= 5000:
                con.executemany("INSERT OR REPLACE INTO files VALUES (?,?,?,?,?,?,?,?,?,?)", batch)
                con.commit()
                batch.clear()
                print(f"[manifest] {n}/{len(todo)}  {time.time() - t0:.0f}s", flush=True)
        con.executemany("INSERT OR REPLACE INTO files VALUES (?,?,?,?,?,?,?,?,?,?)", batch)
        con.commit()
    con.execute("CREATE INDEX IF NOT EXISTS ix_files_kind ON files(kind)")
    con.execute("CREATE INDEX IF NOT EXISTS ix_files_sha ON files(sha256)")
    con.commit()
    print(f"[manifest] done: {n} files in {time.time() - t0:.0f}s", flush=True)


if __name__ == "__main__":
    sys.exit(main())
