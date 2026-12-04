"""Collect every number the textbook needs from f73.db (read-only) and the knowledge base.

Unit of the report: (model, variant, generation). For each unit and layer (confusion, diffusion) it computes, from the
published answers (rows with a run slot):
  runs, programs covered / missing, per-program mean/SD/min/max over runs, overall and per-class means, block-vs-rest
  AUC on program means, mean within-program SD, flip count at the flip threshold, distinct values and the most common
  value's share, share of 0 and 1 scores, label distribution (key dependence / diffusion level),
  highest/lowest/most unstable programs, programs that disagree with their class;
and from all rows of the unit: status/error counts by category, tokens, cost, first/last call, providers.
Model-level: identity, settings, totals, coverage matrix. Writes reports/f73-benchmark/f73_textbook/data/{models,units,programs}.json
and per-unit program tables. Run with the 'firmware' env:  python code/f73-benchmark/textbook/collect.py
"""
import csv
import json
import sqlite3
from collections import Counter, defaultdict
from pathlib import Path

import numpy as np
import pandas as pd
import yaml

ALL = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())
RC, KB = ALL["report"], ALL["kb"]
OUT = Path(RC["out_data"])
LAYERS = ("confusion", "diffusion")


def family(mk):
    for pre, fam in RC["family_rules"].items():
        if mk.startswith(pre):
            return fam
    return "Other"


def auc(pos, neg):
    """Probability that a random positive outscores a random negative (ties count half)."""
    pos, neg = np.asarray(pos, float), np.asarray(neg, float)
    if not len(pos) or not len(neg):
        return None
    gt = (pos[:, None] > neg[None, :]).sum()
    eq = (pos[:, None] == neg[None, :]).sum()
    return float((gt + 0.5 * eq) / (len(pos) * len(neg)))


def r3(x):
    return None if x is None or (isinstance(x, float) and np.isnan(x)) else round(float(x), 3)


def load():
    con = sqlite3.connect(f"file:{RC['f73_db']}?mode=ro&immutable=1", uri=True)
    q = """SELECT x.id AS rid, r.model_key, r.model_label, r.variant, COALESCE(x.input_generation,'untagged') AS gen,
                  x.filename AS algo, x.known_cipher_type AS ctype, r.cfg_api, r.cfg_temperature, r.cfg_reasoning,
                  x.confusion_score, x.key_dependence, x.confusion_status, x.confusion_error_category,
                  x.confusion_provider, x.confusion_started_at, x.confusion_input_tokens, x.confusion_output_tokens,
                  x.diffusion_score, x.diffusion_level, x.diffusion_status, x.diffusion_error_category,
                  x.diffusion_provider, x.diffusion_started_at, x.diffusion_input_tokens, x.diffusion_output_tokens
           FROM results x JOIN runs r ON r.id = x.run_id"""
    res = pd.read_sql(q, con)
    slots = pd.read_sql("SELECT result_id AS rid, layer, run_num FROM run_slots", con)
    costs = pd.read_sql("SELECT result_id AS rid, layer, cost_usd, cost_source FROM layer_costs", con)
    return res, slots, costs


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "units").mkdir(exist_ok=True)
    res, slots, costs = load()
    res["cls"] = res["ctype"].map(RC["class_map"]).fillna(RC["class_default"])
    algo_cls = res.drop_duplicates("algo").set_index("algo")["cls"].to_dict()
    labels = {}
    with open(RC["model_aliases"]) as f:
        for row in csv.DictReader(f):
            labels[row["model_key"]] = row["label"]
    models_json = json.loads(Path(RC["models_json"]).read_text())
    kb = sqlite3.connect(KB["db"], timeout=300)
    # long format per layer
    longs = []
    for L in LAYERS:
        d = res[["rid", "model_key", "variant", "gen", "algo", "cls", f"{L}_score", f"{L}_status",
                 f"{L}_error_category", f"{L}_provider", f"{L}_started_at", f"{L}_input_tokens",
                 f"{L}_output_tokens", "key_dependence" if L == "confusion" else "diffusion_level"]].copy()
        d.columns = ["rid", "model_key", "variant", "gen", "algo", "cls", "score", "status", "err", "provider",
                     "started", "in_tok", "out_tok", "label"]
        d["layer"] = L
        longs.append(d)
    lg = pd.concat(longs, ignore_index=True)
    lg = lg.merge(slots, on=["rid", "layer"], how="left").merge(costs, on=["rid", "layer"], how="left")
    flags = pd.read_sql("SELECT result_id AS rid, layer, flag FROM out_flag", kb)
    verdicts = pd.read_sql("""SELECT i.result_id AS rid, i.layer, i.flag, v.verdict FROM review_verdict v
                              JOIN review_item i ON i.item_id = v.item_id WHERE i.result_id IS NOT NULL""", kb)
    lg_f = flags.merge(lg[["rid", "layer", "model_key", "variant", "gen"]], on=["rid", "layer"])
    lg_v = verdicts.merge(lg[["rid", "layer", "model_key", "variant", "gen"]], on=["rid", "layer"])

    units = []
    for (mk, var, gen), u in lg.groupby(["model_key", "variant", "gen"]):
        unit = {"model": mk, "variant": var, "gen": gen, "layers": {}}
        for L, ul in u.groupby("layer"):
            pub = ul[ul["run_num"].notna() & (ul["status"] == "done") & ul["score"].notna()]
            st = ul["status"].fillna("none").value_counts().to_dict()
            errs = ul[ul["status"] == "error"]["err"].fillna("uncategorised").value_counts().to_dict()
            lay = {"rows": int(len(ul)), "status": st, "errors": errs,
                   "published": int(len(pub)), "runs": sorted(int(r) for r in pub["run_num"].unique()),
                   "first_call": ul["started"].min(), "last_call": ul["started"].max(),
                   "providers": ul["provider"].dropna().value_counts().head(6).to_dict(),
                   "in_tokens": int(ul["in_tok"].fillna(0).sum()), "out_tokens": int(ul["out_tok"].fillna(0).sum()),
                   "cost_usd": r3(ul["cost_usd"].fillna(0).sum()),
                   "flags": lg_f[(lg_f.model_key == mk) & (lg_f.variant == var) & (lg_f.gen == gen)
                                 & (lg_f.layer == L)]["flag"].value_counts().to_dict(),
                   "verdicts": {f"{k[0]}:{k[1]}": int(v) for k, v in
                                lg_v[(lg_v.model_key == mk) & (lg_v.variant == var) & (lg_v.gen == gen)
                                     & (lg_v.layer == L)].groupby(["flag", "verdict"]).size().items()}}
            if len(pub):
                per = pub.groupby("algo")["score"].agg(["mean", "std", "min", "max", "count"])
                per["cls"] = per.index.map(algo_cls)
                vals = pub["score"].round(4)
                vc = vals.value_counts()
                thr = RC["flip_threshold"]
                flips = per[(per["min"] < thr) & (per["max"] >= thr)].index.tolist()
                cls_means = {c: r3(per[per.cls == c]["mean"].mean()) for c in RC["class_order"]}
                lay.update({
                    "n_programs": int(len(per)),
                    "missing_programs": sorted(set(algo_cls) - set(per.index)),
                    "mean": r3(pub["score"].mean()), "class_means": cls_means,
                    "class_n": per["cls"].value_counts().to_dict(),
                    "auc_block_vs_rest": r3(auc(per[per.cls == "block"]["mean"], per[per.cls != "block"]["mean"])),
                    "auc_crypto_vs_other": r3(auc(per[per.cls != "other"]["mean"], per[per.cls == "other"]["mean"])),
                    "mean_within_sd": r3(per["std"].mean()) if per["count"].max() > 1 else None,
                    "flips": flips, "distinct_values": int(vc.size),
                    "mode_value": float(vc.index[0]), "mode_share": r3(vc.iloc[0] / len(vals)),
                    "near_constant": bool(vc.iloc[0] / len(vals) >= RC["constant_mode_share"]),
                    "share_0": r3((vals == 0).mean()), "share_1": r3((vals == 1).mean()),
                    "labels": pub["label"].fillna("(none)").value_counts().to_dict(),
                    "top": [[a, r3(m)] for a, m in per["mean"].sort_values(ascending=False).head(RC["top_n"]).items()],
                    "bottom": [[a, r3(m)] for a, m in per["mean"].sort_values().head(RC["top_n"]).items()],
                    "unstable": [[a, r3(s)] for a, s in per["std"].dropna().sort_values(ascending=False)
                                 .head(RC["top_n"]).items() if s > 0],
                    "block_low": [[a, r3(m)] for a, m in per[(per.cls == "block")
                                  & (per["mean"] < RC["disagree_block_below"])]["mean"].sort_values().items()],
                    "other_high": [[a, r3(m)] for a, m in per[(per.cls == "other")
                                   & (per["mean"] > RC["disagree_other_above"])]["mean"]
                                   .sort_values(ascending=False).items()],
                })
                per.round(4).reset_index().to_csv(OUT / "units" / f"{mk}__{var}__{gen}__{L}.csv", index=False)
            unit["layers"][L] = lay
        units.append(unit)

    models = []
    for mk, m in lg.groupby("model_key"):
        r0 = res[res.model_key == mk].iloc[0]
        mj = models_json.get(mk, {}) if isinstance(models_json.get(mk), dict) else {}
        cov = {}
        for (var, gen), g in m[m["run_num"].notna() & (m.status == "done")].groupby(["variant", "gen"]):
            cov[f"{var}|{gen}"] = {"runs": int(g["run_num"].nunique()), "programs": int(g["algo"].nunique())}
        models.append({
            "key": mk, "label": labels.get(mk, r0["model_label"]), "family": family(mk),
            "api": sorted(res[res.model_key == mk]["cfg_api"].fillna("unknown").unique().tolist()),
            "temperature": sorted(res[res.model_key == mk]["cfg_temperature"].dropna().unique().tolist()),
            "reasoning": sorted(str(x) for x in res[res.model_key == mk]["cfg_reasoning"].dropna().unique()),
            "registry": {k: mj.get(k) for k in ("model_id", "tier", "max_tokens", "reasoning", "provider",
                                                  "temperature") if k in mj},
            "in_registry": mk in models_json,
            "first_call": m["started"].min(), "last_call": m["started"].max(),
            "answers": int(len(m)), "done": int((m.status == "done").sum()),
            "errors": m[m.status == "error"]["err"].fillna("uncategorised").value_counts().to_dict(),
            "status": m["status"].fillna("none").value_counts().to_dict(),
            "cost_usd": r3(m["cost_usd"].fillna(0).sum()),
            "cost_sources": m["cost_source"].fillna("none").value_counts().to_dict(),
            "in_tokens": int(m["in_tok"].fillna(0).sum()), "out_tokens": int(m["out_tok"].fillna(0).sum()),
            "providers": m["provider"].dropna().value_counts().head(10).to_dict(),
            "gens": sorted(m["gen"].unique().tolist()), "variants": sorted(m["variant"].unique().tolist()),
            "coverage": cov,
        })
    programs = (res.drop_duplicates("algo")[["algo", "ctype", "cls"]].sort_values("algo")
                .to_dict(orient="records"))
    (OUT / "units.json").write_text(json.dumps(units, indent=1, default=str))
    (OUT / "models.json").write_text(json.dumps(models, indent=1, default=str))
    (OUT / "programs.json").write_text(json.dumps(programs, indent=1))
    print(f"[collect] {len(models)} models, {len(units)} units, {len(programs)} programs")


if __name__ == "__main__":
    main()
