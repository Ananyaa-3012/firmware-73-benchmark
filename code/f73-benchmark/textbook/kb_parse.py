"""Tier 1, data files: every json/jsonl/csv/tsv/xlsx file in the manifest is accounted for.

- covered_by_harvest: the 2026-09-28 consolidation harvest (/scratch/ananyaa/f73_build/index.sqlite, table src_file)
  already parsed it (matched by path or sha256); its records are in index.rec.
- otherwise the file is opened and read in full here: format, record count, columns/keys, and every record that
  carries a confusion/diffusion score is extracted to ext_score and cross-checked against f73.db.
Tables: data_file(path, status, fmt, n_records, keys, n_scores, n_match_db, n_conflict_db, n_absent_db, error)
        ext_score(path, model, variant, algo, layer, score, run, matched)
Run after kb_manifest.py:  python code/f73-benchmark/textbook/kb_parse.py
"""
import csv
import json
import re
import sqlite3
import sys
from collections import Counter
from multiprocessing import Pool
from pathlib import Path

import yaml

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
CFG, PC = ALL["kb"], ALL["parse"]
csv.field_size_limit(sys.maxsize)
ALGOS = set(json.loads(Path(CFG["algo_map"]).read_text())["73_benchmark"])
ALGO_KEYS = PC["algo_keys"]
MODEL_KEYS = PC["model_keys"]
VARIANT_RE = re.compile(r"(combined-unstripped|combined-stripped|unstripped-ir|stripped-ir|unstripped-asm|stripped-asm)")


def norm_algo(v):
    if not isinstance(v, str):
        return None
    base = Path(v).name
    for suf in PC["algo_suffixes"]:
        base = re.sub(suf, "", base)
    return base if base in ALGOS else None


def records(obj, ctx):
    """Yield (ctx, dict) for every dict anywhere in a JSON value; ctx carries model/variant keys seen above it."""
    if isinstance(obj, dict):
        c = dict(ctx)
        for k in MODEL_KEYS:
            if isinstance(obj.get(k), str):
                c["model"] = obj[k]
        if isinstance(obj.get("variant"), str):
            c["variant"] = obj["variant"]
        yield c, obj
        for k, v in obj.items():
            if isinstance(v, (dict, list)):
                c2 = dict(c)
                if k in ALGOS:
                    c2["algo"] = k
                yield from records(v, c2)
    elif isinstance(obj, list):
        for v in obj:
            yield from records(v, ctx)


def scores_from(ctx, d, path):
    algo = next((norm_algo(d.get(k)) for k in ALGO_KEYS if norm_algo(d.get(k))), None) or ctx.get("algo")
    model = ctx.get("model")
    vm = VARIANT_RE.search(ctx.get("variant") or path)
    out = []
    for layer in ("confusion", "diffusion"):
        s = d.get(f"{layer}_score")
        if s is None and isinstance(d.get(layer), dict):
            s = d[layer].get(f"{layer}_score", d[layer].get("score"))
        if s is None and d.get("layer") == layer:
            s = d.get("score")
        try:
            s = float(s)
        except (TypeError, ValueError):
            continue
        if algo:
            out.append((model, vm.group(1) if vm else None, algo, layer, s, d.get("run_num", d.get("run"))))
    return out


def parse(path):
    p = Path(path)
    ext = p.suffix.lower().lstrip(".")
    keys, n, scores = Counter(), 0, []
    try:
        if ext == "json" or ext == "ipynb":
            obj = json.loads(p.read_text(errors="replace"))
            for ctx, d in records(obj, {}):
                n += 1
                keys.update(list(d)[:50])
                scores += scores_from(ctx, d, path)
        elif ext == "jsonl":
            with open(p, errors="replace") as f:
                for line in f:
                    line = line.strip()
                    if not line:
                        continue
                    try:
                        obj = json.loads(line)
                    except ValueError:
                        keys["__bad_line__"] += 1
                        continue
                    for ctx, d in records(obj, {}):
                        n += 1
                        keys.update(list(d)[:50])
                        scores += scores_from(ctx, d, path)
        elif ext in ("csv", "tsv"):
            with open(p, errors="replace", newline="") as f:
                rd = csv.DictReader(f, delimiter="\t" if ext == "tsv" else ",")
                for row in rd:
                    n += 1
                    ctx = {"model": next((row[k] for k in MODEL_KEYS if row.get(k)), None),
                           "variant": row.get("variant")}
                    scores += scores_from(ctx, row, path)
                keys.update(rd.fieldnames or [])
        elif ext in ("xlsx", "xlsm"):
            import openpyxl
            wb = openpyxl.load_workbook(p, read_only=True, data_only=True)
            for ws in wb.worksheets:
                it = ws.iter_rows(values_only=True)
                head = [str(h) for h in (next(it, None) or [])]
                keys.update(f"{ws.title}:{h}" for h in head)
                for row in it:
                    n += 1
                    d = dict(zip(head, row))
                    ctx = {"model": next((d[k] for k in MODEL_KEYS if d.get(k)), None), "variant": d.get("variant")}
                    scores += scores_from(ctx, d, path)
        else:
            return path, "skipped_ext", ext, 0, "", [], None
    except Exception as e:                                   # noqa: BLE001 - recorded per file
        return path, "error", ext, n, json.dumps(keys.most_common(40)), scores, str(e)[:300]
    return path, "parsed", ext, n, json.dumps(keys.most_common(40)), scores, None


def main():
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("""
    DROP TABLE IF EXISTS data_file; DROP TABLE IF EXISTS ext_score;
    CREATE TABLE data_file(path TEXT PRIMARY KEY, status TEXT, fmt TEXT, n_records INTEGER, keys TEXT,
      n_scores INTEGER, n_match_db INTEGER, n_conflict_db INTEGER, n_absent_db INTEGER, error TEXT);
    CREATE TABLE ext_score(path TEXT, model TEXT, variant TEXT, algo TEXT, layer TEXT, score REAL, run TEXT,
      matched TEXT);""")
    idx = sqlite3.connect(f"file:{PC['harvest_index']}?mode=ro&immutable=1", uri=True)
    hp = {r[0] for r in idx.execute("SELECT path FROM src_file")}
    hs = {r[0] for r in idx.execute("SELECT sha256 FROM src_file WHERE sha256 IS NOT NULL")}
    f73 = sqlite3.connect(f"file:{ALL['detect']['f73_db']}?mode=ro&immutable=1", uri=True)
    alias = {}
    with open(CFG["model_aliases"]) as f:
        for row in csv.DictReader(f):
            for a in [row["model_key"], row["label"]] + row["alias"].split("|"):
                alias[a.lower()] = row["model_key"]
    known = {}
    for mk, var, algo, cs, ds in f73.execute("""SELECT r.model_key, r.variant, x.filename, x.confusion_score,
                                                x.diffusion_score FROM results x JOIN runs r ON r.id=x.run_id"""):
        for layer, s in (("confusion", cs), ("diffusion", ds)):
            if s is not None:
                known.setdefault((mk, var, algo, layer), set()).add(round(s, 4))
                known.setdefault((None, var, algo, layer), set()).add(round(s, 4))
    exts = tuple(PC["exts"])
    files = kb.execute(f"""SELECT path, sha256, kind FROM files WHERE ext IN ({','.join('?' * len(exts))})
                           AND kind NOT IN ('corpus','model_weights','langfuse_store','secret')""", exts).fetchall()
    todo = []
    for path, sha, kind in files:
        if path in hp or (sha and sha in hs):
            kb.execute("INSERT INTO data_file(path, status) VALUES (?, 'covered_by_harvest')", (path,))
        else:
            todo.append(path)
    kb.commit()
    print(f"[parse] {len(files)} data files; {len(files) - len(todo)} covered by harvest; {len(todo)} to read",
          flush=True)
    with Pool(CFG["workers"]) as pool:
        for i, (path, status, fmt, n, keys, scores, err) in enumerate(
                pool.imap_unordered(parse, todo, chunksize=8), 1):
            m = c = a = 0
            rows = []
            for model, var, algo, layer, s, run in scores:
                mk = alias.get((model or "").lower())
                vals = known.get((mk, var, algo, layer)) if mk and var else known.get((None, var, algo, layer))
                if vals is None:
                    tag = "absent"
                    a += 1
                elif round(s, 4) in vals:
                    tag = "match"
                    m += 1
                else:
                    tag = "conflict"
                    c += 1
                rows.append((path, model, var, algo, layer, s, str(run) if run is not None else None, tag))
            kb.executemany("INSERT INTO ext_score VALUES (?,?,?,?,?,?,?,?)", rows)
            kb.execute("INSERT OR REPLACE INTO data_file VALUES (?,?,?,?,?,?,?,?,?,?)",
                       (path, status, fmt, n, keys, len(scores), m, c, a, err))
            if i % 1000 == 0:
                kb.commit()
                print(f"[parse] {i}/{len(todo)}", flush=True)
    kb.commit()
    for r in kb.execute("SELECT status, COUNT(*), SUM(n_scores), SUM(n_match_db), SUM(n_conflict_db), "
                        "SUM(n_absent_db) FROM data_file GROUP BY status"):
        print("  ", r)


if __name__ == "__main__":
    main()
