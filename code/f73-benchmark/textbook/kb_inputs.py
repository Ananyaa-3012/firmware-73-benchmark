"""Tier 1, inputs: every program input file, every rendered prompt file, and every stored request body in f73.db.

input_file(path, kind, lines, bytes, banner, triple, n_defs, n_dbg, n_placeholder_names, own_name_hits, algo,
           variant_guess)
    .ll/.s files: compiler/lifter banner, target triple, functions defined, debug markers, placeholder names
    (FUN_/function_/sub_), and whether the program's own name survives (leakage in stripped variants).
prompt_req(sha, result_id, layer, model_key, variant, gen, algo, started, api_model, provider, max_tokens,
           temperature, top_p, reasoning, response_format, prompt_chars, template_sig, no_callees, entry_hint)
    one row per distinct (request sha, result, layer); template_sig = hash of the prose lines only, so prompt-template
    versions can be dated and compared across models.
prompt_file(path, chars, template_sig, no_callees)  rendered prompt files on disk.
Run: python code/f73-benchmark/textbook/kb_inputs.py
"""
import hashlib
import json
import re
import sqlite3
from pathlib import Path

import yaml
import zstandard

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
CFG, IC = ALL["kb"], ALL["inputs"]
ALGOS = sorted(json.loads(Path(CFG["algo_map"]).read_text())["73_benchmark"], key=len, reverse=True)
CODEISH = re.compile(r"[%@;{}]|0x|\b(mov|lea|call|ret|push|pop|jmp|je|jne|add|sub|xor|and|or|shl|shr|define|load|"
                     r"store|br|icmp|getelementptr|phi|alloca)\b")
WORD = re.compile(r"[A-Za-z]{2,}")
PLACEHOLDER = re.compile(r"\b(FUN_[0-9a-f]+|function_[0-9a-f]+|sub_[0-9a-f]+)\b")
VARIANT = re.compile(r"(combined[-_]unstripped|combined[-_]stripped|unstripped[-_]ir|stripped[-_]ir|"
                     r"unstripped[-_]asm|stripped[-_]asm|unstripped|stripped)")


RULER = re.compile(r"^\s*[─━=\-]{20,}\s*$", re.M)


def template_sig(text):
    """Hash of the prompt with its code removed. Prompts are split by ruler lines into titled sections; the INPUT
    section (and any section that is mostly code) is dropped. Prompts without rulers fall back to prose lines."""
    parts = RULER.split(text)
    if len(parts) >= 3:
        keep, skip_next = [], False
        for part in parts:
            title = part.strip().splitlines()[0].strip() if part.strip() else ""
            if skip_next:
                skip_next = False
                continue
            if re.fullmatch(IC["input_title_regex"], title, re.I):
                keep.append(title)
                skip_next = True             # the section body after the INPUT title holds the code
                continue
            lines = part.splitlines()
            codeish = sum(bool(CODEISH.search(ln)) for ln in lines)
            if lines and codeish / len(lines) > 0.5:
                continue
            keep.append(part.strip())
        return hashlib.sha256("\n".join(keep).encode()).hexdigest()[:16]
    prose = [ln.strip() for ln in text.splitlines()
             if len(WORD.findall(ln)) >= IC["prose_min_words"] and not CODEISH.search(ln)]
    return "p" + hashlib.sha256("\n".join(prose).encode()).hexdigest()[:15]


def algo_of(path):
    name = Path(path).name.lower()
    return next((a for a in ALGOS if name.startswith(a.lower())), None)


def scan_input(path):
    txt = Path(path).read_text(errors="replace")
    lines = txt.splitlines()
    banner = next((ln.strip() for ln in lines[:40] if re.search(IC["banner_regex"], ln, re.I)), None)
    triple = next((ln.split("=", 1)[1].strip().strip('"') for ln in lines[:80] if ln.startswith("target triple")),
                  None)
    if path.endswith(".ll"):
        n_defs = sum(ln.startswith("define ") for ln in lines)
        n_dbg = txt.count("!dbg") + txt.count("llvm.dbg.")
    else:
        n_defs = sum(bool(re.match(r"^[A-Za-z_.$][\w.$@]*:\s*$", ln)) and not ln.startswith(".L") for ln in lines)
        n_dbg = sum(ln.lstrip().startswith((".loc", ".cfi", ".file")) for ln in lines)
    algo = algo_of(path)
    own = len(re.findall(re.escape(algo), txt, re.I)) if algo and len(algo) >= 3 else None
    vm = VARIANT.search(path.lower())
    return (path, "ll" if path.endswith(".ll") else "s", len(lines), len(txt), banner, triple, n_defs, n_dbg,
            len(PLACEHOLDER.findall(txt)), own, algo, vm.group(1) if vm else None)


def prompt_text(body):
    try:
        j = json.loads(body)
    except ValueError:
        return body, {}
    inner = j.get("body", j)
    msgs = inner.get("messages") or j.get("messages") or []
    parts = []
    for m in msgs:
        c = m.get("content")
        if isinstance(c, list):
            c = "\n".join(x.get("text", "") for x in c if isinstance(x, dict))
        if m.get("role") == "user" and c:
            parts.append(c)
    params = {k: inner.get(k, j.get(k)) for k in ("model", "max_tokens", "max_completion_tokens", "temperature",
                                                  "top_p", "reasoning", "response_format", "provider")}
    return "\n".join(parts), params


def main():
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("""
    DROP TABLE IF EXISTS input_file; DROP TABLE IF EXISTS prompt_req; DROP TABLE IF EXISTS prompt_file;
    CREATE TABLE input_file(path TEXT PRIMARY KEY, kind TEXT, lines INTEGER, bytes INTEGER, banner TEXT, triple TEXT,
      n_defs INTEGER, n_dbg INTEGER, n_placeholder_names INTEGER, own_name_hits INTEGER, algo TEXT, variant_guess TEXT);
    CREATE TABLE prompt_req(sha TEXT, result_id INTEGER, layer TEXT, model_key TEXT, variant TEXT, gen TEXT,
      algo TEXT, started TEXT, api_model TEXT, provider TEXT, max_tokens INTEGER, temperature REAL, top_p REAL,
      reasoning TEXT, response_format TEXT, prompt_chars INTEGER, template_sig TEXT, no_callees INTEGER,
      entry_hint TEXT);
    CREATE TABLE prompt_file(path TEXT PRIMARY KEY, chars INTEGER, template_sig TEXT, no_callees INTEGER);""")
    # 1. input files
    ins = kb.execute("SELECT path FROM files WHERE ext IN ('ll','s') AND note IS NULL "
                     "AND kind NOT IN ('corpus','secret')").fetchall()
    for (p,) in ins:
        try:
            kb.execute(f"INSERT INTO input_file VALUES ({','.join('?' * 12)})", scan_input(p))
        except Exception as e:                       # noqa: BLE001
            kb.execute("INSERT INTO input_file(path, banner) VALUES (?, ?)", (p, f"error:{e}"))
    kb.commit()
    print(f"[inputs] {len(ins)} .ll/.s files", flush=True)
    # 2. rendered prompt files on disk
    pf = kb.execute("SELECT path FROM files WHERE note IS NULL AND ext='txt' AND (path LIKE '%/prompts/%' "
                    "OR path LIKE '%/prompts_aes/%' OR path LIKE '%prompt%template%')").fetchall()
    for (p,) in pf:
        t = Path(p).read_text(errors="replace")
        kb.execute("INSERT INTO prompt_file VALUES (?,?,?,?)",
                   (p, len(t), template_sig(t), int(bool(re.search(IC["no_callee_regex"], t)))))
    kb.commit()
    print(f"[inputs] {len(pf)} prompt files", flush=True)
    # 3. stored request bodies
    src = sqlite3.connect(f"file:{ALL['detect']['f73_db']}?mode=ro&immutable=1", uri=True)
    dz = zstandard.ZstdDecompressor()
    cache = {}
    n = 0
    for layer in ("confusion", "diffusion"):
        q = f"""SELECT x.{layer}_request_sha, x.id, r.model_key, r.variant, x.input_generation, x.filename,
                       x.{layer}_started_at FROM results x JOIN runs r ON r.id = x.run_id
                WHERE x.{layer}_request_sha IS NOT NULL"""
        batch = []
        for sha, rid, mk, var, gen, algo, started in src.execute(q):
            if sha not in cache:
                row = src.execute("SELECT z FROM api_bodies WHERE sha=?", (sha,)).fetchone()
                if not row:
                    cache[sha] = None
                else:
                    text, prm = prompt_text(dz.decompress(row[0]).decode(errors="replace"))
                    m = re.search(IC["entry_regex"], text)
                    cache[sha] = (prm.get("model"), json.dumps(prm.get("provider")) if prm.get("provider") else None,
                                  prm.get("max_tokens") or prm.get("max_completion_tokens"), prm.get("temperature"),
                                  prm.get("top_p"), json.dumps(prm.get("reasoning")) if prm.get("reasoning") else None,
                                  json.dumps(prm.get("response_format"))[:200] if prm.get("response_format") else None,
                                  len(text), template_sig(text),
                                  int(bool(re.search(IC["no_callee_regex"], text))), (m.group(1) or m.group(2)) if m else None)
            v = cache[sha]
            batch.append((sha, rid, layer, mk, var, gen, algo, started) + (v if v else (None,) * 11))
            n += 1
            if len(batch) >= 5000:
                kb.executemany(f"INSERT INTO prompt_req VALUES ({','.join('?' * 19)})", batch)
                kb.commit()
                batch.clear()
                print(f"[inputs] {n} requests", flush=True)
        kb.executemany(f"INSERT INTO prompt_req VALUES ({','.join('?' * 19)})", batch)
        kb.commit()
    print(f"[inputs] done: {n} requests, {len(cache)} distinct bodies", flush=True)


if __name__ == "__main__":
    main()
