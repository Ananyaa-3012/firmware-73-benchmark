"""Prepare the flagged-answer review: cluster detector flags, sample answers per cluster, cut focused excerpts.

Cluster key: names_other_family -> (model, algo, other families); other judged flags -> (flag, model).
Every cluster gets up to review.per_cluster sampled answers (all answers for the rare flags in review.take_all).
Identical-answer groups (dup_group same_answer_diff_algo) are all included.
Writes table review_item and shards_review/review_NNN.json for the Haiku reviewers.
Run: python code/f73-benchmark/textbook/kb_review_prep.py
"""
import json
import re
import sqlite3
from collections import defaultdict
from pathlib import Path

import yaml

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
CFG, RC, DC = ALL["kb"], ALL["review"], ALL["detect"]
FAM = {k: re.compile(v) for k, v in DC["families"].items()}


def excerpt(raw, flag, detail):
    if flag == "names_other_family":
        for fam in detail.split(","):
            m = FAM[fam].search(raw)
            if m:
                a = max(0, m.start() - RC["context_chars"])
                return f"...{raw[a: m.end() + RC['context_chars']]}..."
    if len(raw) <= RC["head_chars"] + RC["tail_chars"]:
        return raw
    return raw[: RC["head_chars"]] + "\n[... middle omitted ...]\n" + raw[-RC["tail_chars"]:]


def main():
    kb = sqlite3.connect(CFG["db"], timeout=300)
    src = sqlite3.connect(f"file:{DC['f73_db']}?mode=ro&immutable=1", uri=True)
    kb.executescript("""DROP TABLE IF EXISTS review_item; CREATE TABLE review_item(item_id TEXT PRIMARY KEY,
      cluster TEXT, cluster_size INTEGER, flag TEXT, result_id INTEGER, layer TEXT, model_key TEXT, variant TEXT,
      gen TEXT, algo TEXT, score REAL, detail TEXT, shard INTEGER);""")
    clusters = defaultdict(list)
    q = """SELECT f.flag, f.detail, o.result_id, o.layer, o.model_key, o.variant, o.gen, o.algo, o.score
           FROM out_flag f JOIN out_row o ON o.result_id = f.result_id AND o.layer = f.layer
           WHERE f.flag IN ({})""".format(",".join("?" * len(RC["judge_flags"])))
    for flag, det, rid, layer, mk, var, gen, algo, score in kb.execute(q, RC["judge_flags"]):
        key = f"{flag}|{mk}|{algo}|{det}" if flag == "names_other_family" else f"{flag}|{mk}"
        clusters[key].append((flag, det, rid, layer, mk, var, gen, algo, score))
    items = []
    for key, members in sorted(clusters.items()):
        flag = members[0][0]
        take = members if flag in RC["take_all"] else members[:: max(1, len(members) // RC["per_cluster"])][
                                                                  : RC["per_cluster"]]
        for i, (flag, det, rid, layer, mk, var, gen, algo, score) in enumerate(take):
            raw = src.execute(f"SELECT {layer}_raw_output FROM results WHERE id=?", (rid,)).fetchone()[0] or ""
            items.append({"item_id": f"{rid}:{layer}:{flag}", "cluster": key, "cluster_size": len(members),
                          "flag": flag, "detail": det, "model": mk, "program": algo, "variant": var, "gen": gen,
                          "layer": layer, "score": score, "excerpt": excerpt(raw, flag, det or "")})
    for sha, layer, mk, var, n, algos in kb.execute("SELECT sha, layer, model_key, variant, n_algos, algos "
                                                    "FROM dup_group WHERE kind='same_answer_diff_algo'"):
        rid = None
        for a in algos.split(","):
            row = src.execute(f"""SELECT x.id, x.{layer}_raw_output, x.input_generation FROM results x
                JOIN runs r ON r.id=x.run_id WHERE r.model_key=? AND r.variant=? AND x.filename=?
                AND x.{layer}_status='done' LIMIT 1""", (mk, var, a)).fetchone()
            if row:
                rid, raw, gen = row
                break
        items.append({"item_id": f"dup:{sha}:{layer}", "cluster": f"same_answer|{mk}|{var}", "cluster_size": n,
                      "flag": "same_answer_diff_algo", "detail": algos, "model": mk, "program": algos,
                      "variant": var, "gen": gen if rid else None, "layer": layer, "score": None,
                      "excerpt": excerpt(raw or "", "", "") if rid else ""})
    shards, cur, size = [], [], 0
    for it in items:
        n = len(it["excerpt"]) + 300
        if cur and size + n > RC["shard_chars"]:
            shards.append(cur)
            cur, size = [], 0
        cur.append(it)
        size += n
    if cur:
        shards.append(cur)
    out = Path(CFG["dir"]) / "shards_review"
    out.mkdir(exist_ok=True)
    for i, s in enumerate(shards):
        (out / f"review_{i:03d}.json").write_text(json.dumps(s, indent=1))
        kb.executemany("INSERT OR REPLACE INTO review_item VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)",
                       [(it["item_id"], it["cluster"], it["cluster_size"], it["flag"],
                         int(it["item_id"].split(":")[0]) if it["item_id"][0].isdigit() else None, it["layer"],
                         it["model"], it["variant"], it["gen"], it["program"], it["score"], it["detail"], i)
                        for it in s])
    kb.commit()
    print(f"[review] {len(clusters)} clusters, {len(items)} items, {len(shards)} shards")
    for r in kb.execute("SELECT flag, COUNT(DISTINCT cluster), COUNT(*) FROM review_item GROUP BY flag"):
        print("  ", r)


if __name__ == "__main__":
    main()
