"""Tier 1, raw outputs: run the anomaly detectors over every answer (both layers) in f73.db.

Writes to the KB:
  out_row(result_id, layer, model_key, variant, gen, algo, status, score, chars, out_tokens, json_ok, json_score,
          missing_keys, families_named, other_families, flags)
  out_flag(result_id, layer, flag, detail)                       one row per raised flag
  dup_group(kind, sha, layer, model_key, variant, n_algos, algos) identical prompts / identical answers across programs
A flag is a candidate for review, never a finding by itself.
Run: python code/f73-benchmark/textbook/kb_detect.py
"""
import json
import re
import sqlite3
from collections import defaultdict
from pathlib import Path

import yaml

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
CFG, DC = ALL["kb"], ALL["detect"]
FAM = {k: re.compile(v) for k, v in DC["families"].items()}
PLACE = re.compile(DC["placeholder_regex"], re.IGNORECASE)
REFUSE = re.compile(DC["refusal_regex"], re.IGNORECASE)
FENCE = re.compile(r"```(?:json)?\s*(\{.*\})\s*```", re.DOTALL)


def own_families(algo):
    own = {f for f, rx in FAM.items() if rx.search(algo) or f in algo.lower()}
    return own | set(DC["own_extra"].get(algo, []))


def parse_json(raw):
    if not raw:
        return None
    m = FENCE.search(raw)
    txt = m.group(1) if m else raw[raw.find("{"): raw.rfind("}") + 1]
    try:
        return json.loads(txt)
    except (ValueError, TypeError):
        return None


def repetition(raw):
    w, k = DC["repetition"]["window"], DC["repetition"]["min_repeats"]
    if len(raw) < w * k:
        return None
    probe = raw[len(raw) // 2: len(raw) // 2 + w]
    return probe if raw.count(probe) >= k else None


def main():
    src = sqlite3.connect(f"file:{DC['f73_db']}?mode=ro&immutable=1", uri=True)
    kb = sqlite3.connect(CFG["db"], timeout=300)
    kb.executescript("""
    DROP TABLE IF EXISTS out_row; DROP TABLE IF EXISTS out_flag; DROP TABLE IF EXISTS dup_group;
    CREATE TABLE out_row(result_id INTEGER, layer TEXT, model_key TEXT, variant TEXT, gen TEXT, algo TEXT,
      status TEXT, error_category TEXT, score REAL, chars INTEGER, out_tokens INTEGER, json_ok INTEGER,
      json_score REAL, missing_keys TEXT, families_named TEXT, other_families TEXT, flags TEXT);
    CREATE TABLE out_flag(result_id INTEGER, layer TEXT, flag TEXT, detail TEXT);
    CREATE TABLE dup_group(kind TEXT, sha TEXT, layer TEXT, model_key TEXT, variant TEXT, n_algos INTEGER, algos TEXT);
    """)
    models = json.loads(Path(DC["models_json"]).read_text())
    maxtok = {k: (v.get("max_tokens") if isinstance(v, dict) else None) for k, v in models.items()}
    costs = {(r[0], r[1]): r[2] for r in src.execute("SELECT result_id, layer, output_tokens FROM layer_costs")}
    lengths = defaultdict(list)
    rows, flags = [], []
    req_groups, ans_groups = defaultdict(set), defaultdict(set)
    q = """SELECT x.id, r.model_key, r.variant, x.input_generation, x.filename,
             x.{L}_status, x.{L}_error_category, x.{L}_score, x.{L}_raw_output, x.{L}_request_sha, x.{L}_missing_fields
           FROM results x JOIN runs r ON r.id = x.run_id"""
    for layer in ("confusion", "diffusion"):
        for rid, mk, var, gen, algo, st, ec, score, raw, req, miss in src.execute(q.format(L=layer)):
            raw = raw or ""
            f = []
            j = parse_json(raw) if raw else None
            jscore = None
            missing = []
            if raw:
                if j is None:
                    f.append(("json_unparseable", raw[:200]))
                else:
                    missing = [k for k in DC["expected_keys"][layer] if k not in j]
                    blanks = [k for k, v in j.items() if v in ("", None, [], {})]
                    if missing:
                        f.append(("missing_keys", ",".join(missing)))
                    if blanks:
                        f.append(("blank_fields", ",".join(blanks)))
                    jscore = j.get(f"{layer}_score")
                    if isinstance(jscore, (int, float)) and score is not None and abs(jscore - score) > 1e-6:
                        f.append(("score_mismatch", f"json={jscore} stored={score}"))
                if len(raw) < DC["short_chars"] and st == "done":
                    f.append(("very_short", raw))
                if PLACE.search(raw):
                    f.append(("placeholder", PLACE.search(raw).group(0)))
                if REFUSE.search(raw):
                    f.append(("refusal_phrase", REFUSE.search(raw).group(0)))
                rep = repetition(raw)
                if rep:
                    f.append(("repetition_loop", rep))
                na = sum(ord(ch) > 127 for ch in raw) / len(raw)
                if na > DC["nonascii_fraction"]:
                    f.append(("non_ascii", f"{na:.2f}"))
            named = sorted(fa for fa, rx in FAM.items() if rx.search(raw[:6000]))
            other = sorted(set(named) - own_families(algo) - {"feistel"})
            if other and st == "done":
                f.append(("names_other_family", ",".join(other)))
            ot = costs.get((rid, layer))
            cap = maxtok.get(mk)
            if ot and cap and ot >= DC["cap_fraction"] * cap:
                f.append(("output_cap_hit", f"{ot}/{cap}"))
            if score is not None and score in (0.0, 1.0) and st == "done":
                f.append((f"score_{int(score)}", ""))
            if st and st != "done":
                f.append((f"status_{st}", ec or ""))
            if req:
                req_groups[(req, layer, mk, var)].add(algo)
            if raw and st == "done":
                ans_groups[(str(hash(raw)), layer, mk, var)].add(algo)
            lengths[mk].append(len(raw))
            rows.append((rid, layer, mk, var, gen, algo, st, ec, score, len(raw), ot, int(j is not None),
                         jscore if isinstance(jscore, (int, float)) else None, ",".join(missing),
                         ",".join(named), ",".join(other), ",".join(x[0] for x in f)))
            flags.extend((rid, layer, a, str(b)[:500]) for a, b in f)
    # very long outputs relative to the model's own distribution
    thr = {}
    for mk, ls in lengths.items():
        s = sorted(ls)
        thr[mk] = s[min(len(s) - 1, int(DC["long_quantile"] * len(s)))] if s else 0
    for r in rows:
        if r[9] and thr[r[2]] and r[9] > thr[r[2]]:
            flags.append((r[0], r[1], "very_long", f"{r[9]} chars > p{DC['long_quantile']} {thr[r[2]]}"))
    kb.executemany(f"INSERT INTO out_row VALUES ({','.join('?' * 17)})", rows)
    kb.executemany("INSERT INTO out_flag VALUES (?,?,?,?)", flags)
    for kind, groups in (("same_prompt_diff_algo", req_groups), ("same_answer_diff_algo", ans_groups)):
        kb.executemany("INSERT INTO dup_group VALUES (?,?,?,?,?,?,?)",
                       [(kind, k[0], k[1], k[2], k[3], len(v), ",".join(sorted(v))) for k, v in groups.items()
                        if len(v) > 1])
    kb.execute("CREATE INDEX IF NOT EXISTS ix_out_flag ON out_flag(flag)")
    kb.commit()
    print(f"[detect] {len(rows)} answers, {len(flags)} flags", flush=True)
    for r in kb.execute("SELECT flag, COUNT(*) FROM out_flag GROUP BY flag ORDER BY 2 DESC"):
        print("  ", r)
    for r in kb.execute("SELECT kind, COUNT(*), SUM(n_algos) FROM dup_group GROUP BY kind"):
        print("  ", r)


if __name__ == "__main__":
    main()
