"""Send the saved AES Matmul calls to Langfuse as traces, so the prompts and answers can be read there.

Sources: the Gemini AI Studio calls (code/aes-matmul-lookalikes/runs/aes_gemini_run.py) and the Claude CLI sandbox calls
(langfuse.claude_cli_calls). One trace per model x run x variant x algo, holding one span for the algo with the
confusion and diffusion generations under it; both scores sit on the trace, so they show as columns in the traces
table. Traces of one model run share a session. Re-sending is safe: ids are derived from the call, so a call lands
in the same place however often this runs. Credentials are the LANGFUSE_* lines of the env file named in
code/aes-matmul-lookalikes/config/aes_gemini.yaml (langfuse.env_file); they are never printed.

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/runs/aes_gemini_langfuse.py                     # every saved call
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/runs/aes_gemini_langfuse.py --models Gemini_3.8_Flash
"""

from __future__ import annotations

import argparse
import base64
import hashlib
import json
import sys
import urllib.request
from collections import defaultdict
from datetime import datetime, timedelta
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import aes_gemini_run as runner  # noqa: E402  (same config, prompts and call layout)

CFG = runner.CFG["langfuse"]
LAYERS = ("confusion", "diffusion")


def creds():
    out = {}
    for line in Path(CFG["env_file"]).read_text().splitlines():
        line = line.strip()
        if line.startswith("LANGFUSE_") and "=" in line:
            k, v = line.split("=", 1)
            out[k.strip()] = v.strip().strip('"').strip("'")
    host = (out.get("LANGFUSE_HOST") or out.get("LANGFUSE_BASE_URL") or "").rstrip("/")
    if not (host and out.get("LANGFUSE_PUBLIC_KEY") and out.get("LANGFUSE_SECRET_KEY")):
        sys.exit(f"LANGFUSE_HOST/PUBLIC_KEY/SECRET_KEY not found in {CFG['env_file']}")
    auth = base64.b64encode(f"{out['LANGFUSE_PUBLIC_KEY']}:{out['LANGFUSE_SECRET_KEY']}".encode()).decode()
    return host, auth


def uid(*parts, n=32):
    return hashlib.sha256("|".join(parts).encode()).hexdigest()[:n]


def attr(k, v):
    if isinstance(v, list):
        return {"key": k, "value": {"arrayValue": {"values": [{"stringValue": str(x)} for x in v]}}}
    return {"key": k, "value": {"stringValue": v if isinstance(v, str) else json.dumps(v)}}


def ns(iso):
    return str(int(datetime.fromisoformat(iso).timestamp() * 1e9))


def gemini_calls():
    """Saved AI Studio calls, normalised to one dict per call."""
    for model_dir in sorted((runner.OUT / "calls").iterdir()):
        for path in sorted(model_dir.rglob("*.json")):
            if path.name.endswith(".response.json"):
                continue
            rec = json.loads(path.read_text())
            if rec.get("status") != "ok":
                continue
            run_dir = path.relative_to(model_dir).parts[0]
            run = int(run_dir[1:]) if run_dir.startswith("r") and run_dir[1:].isdigit() else 1
            # the prompt is rebuilt from the same templates and inputs; the stored hash proves it is the one sent
            prompt = runner.build_prompt(rec["variant"], rec["program"], rec["layer"])
            resp_path = path.with_suffix(".response.json")
            thoughts = ""
            if resp_path.exists():
                parts = json.loads(resp_path.read_text()).get("candidates", [{}])[0].get("content", {}).get("parts", [])
                thoughts = "".join(p.get("text", "") for p in parts if p.get("thought"))
            usage = rec.get("usage") or {}
            end = datetime.fromisoformat(rec["finished_at"])
            yield {"source": "gemini-ai-studio", "model_label": rec["model_label"],
                   "model": rec["model_id"].split("/")[-1], "run": run, "variant": rec["variant"],
                   "program": rec["program"], "layer": rec["layer"], "prompt": prompt, "answer": rec["answer"],
                   "thoughts": thoughts, "parsed": rec["parsed"],
                   "start": (end - timedelta(seconds=rec.get("wall_s") or 0)).isoformat(), "end": rec["finished_at"],
                   "usage": {"input": usage.get("promptTokenCount"), "output": usage.get("candidatesTokenCount"),
                             "reasoning": usage.get("thoughtsTokenCount")},
                   "cost": None,
                   "meta": {"model_version": rec.get("model_version"), "attempts": rec.get("attempts"),
                            "wall_s": rec.get("wall_s"), "key_var": rec.get("key_var"),
                            "prompt_sha256": rec["prompt_sha256"],
                            "prompt_matches_hash": hashlib.sha256(prompt.encode()).hexdigest() == rec["prompt_sha256"]}}


def claude_cli_calls():
    """Saved Claude CLI sandbox calls (schema f73-claude-cli-call/1), normalised the same way."""
    for path in sorted(Path(CFG["claude_cli_calls"]).rglob("*.json")):
        rec = json.loads(path.read_text())
        if rec.get("schema") != "f73-claude-cli-call/1" or rec.get("status") != "ok":
            continue
        usage, timing = rec.get("usage") or {}, rec.get("timing") or {}
        yield {"source": "claude-cli-sandbox", "model_label": rec["label"], "model": rec["model_id"],
               "run": rec["run_num"], "variant": rec["variant"], "program": rec["algo"], "layer": rec["layer"],
               "prompt": rec["prompt"], "answer": rec["answer"], "thoughts": "", "parsed": rec["parsed"],
               "start": timing["started_at"], "end": timing["finished_at"],
               "usage": {"input": usage.get("input_tokens"), "output": usage.get("output_tokens"),
                         "cache_read_input_tokens": usage.get("cache_read_input_tokens"),
                         "cache_creation_input_tokens": usage.get("cache_creation_input_tokens")},
               "cost": (rec.get("cost") or {}).get("computed_usd"),
               "meta": {"sample_id": rec["sample_id"], "effort": rec.get("effort"), "attempts": rec.get("n_attempts"),
                        "prompt_sha256": rec["prompt_sha256"],
                        "claude_version": (rec.get("environment") or {}).get("claude_version")}}


def algo_trace(calls):
    """One trace for one model x run x variant x algo: an algo span with one generation per layer, plus the
    trace-level scores."""
    c0 = calls[0]
    key = f"{c0['model_label']}|r{c0['run']}|{c0['variant']}|{c0['program']}"
    tid, root = uid("algo-trace", key), uid("algo-span", key, n=16)
    by_layer = {c["layer"]: c for c in calls}
    summary = {layer: ({"score": by_layer[layer]["parsed"].get("score"), "level": by_layer[layer]["parsed"].get("level")}
                       if layer in by_layer else "missing") for layer in LAYERS}
    scored = [layer for layer in LAYERS if layer in by_layer and by_layer[layer]["parsed"].get("score") is not None]
    start, end = min(c["start"] for c in calls), max(c["end"] for c in calls)
    meta = {"model": c0["model"], "variant": c0["variant"], "program": c0["program"], "run": c0["run"],
            "source": c0["source"], "calls": len(calls), "layers_scored": scored,
            "missing": [layer for layer in LAYERS if layer not in scored]}
    name = f"{c0['program']} · {c0['model_label']} · {c0['variant']} · r{c0['run']}"
    spans = [{"traceId": tid, "spanId": root, "name": c0["program"], "kind": 1,
              "startTimeUnixNano": ns(start), "endTimeUnixNano": ns(end),
              "attributes": [attr("langfuse.environment", CFG["environment"]),
                             attr("langfuse.session.id", f"aes-{c0['model_label']}-r{c0['run']}"),
                             attr("langfuse.trace.name", name),
                             attr("langfuse.trace.tags", [c0["model_label"], c0["variant"], c0["program"],
                                                          f"run{c0['run']}", c0["source"]]),
                             attr("langfuse.trace.input", {"program": c0["program"], "variant": c0["variant"],
                                                           "model": c0["model"], "run": c0["run"]}),
                             attr("langfuse.trace.output", summary),
                             attr("langfuse.observation.type", "span"),
                             attr("langfuse.observation.input", {layer: by_layer[layer]["prompt"][:300] + " …"
                                                                 for layer in LAYERS if layer in by_layer}),
                             attr("langfuse.observation.output", summary)]
              + [attr(f"langfuse.trace.metadata.{k}", v) for k, v in meta.items()]
              + [attr(f"langfuse.observation.metadata.{k}", v) for k, v in meta.items()]}]
    scores = []
    for layer in LAYERS:
        c = by_layer.get(layer)
        if not c:
            continue
        gid = uid("gen", key, layer, n=16)
        usage = {k: v for k, v in c["usage"].items() if v is not None}
        gen_attrs = [attr("langfuse.environment", CFG["environment"]),
                     attr("langfuse.observation.type", "generation"),
                     attr("langfuse.observation.model.name", c["model"]),
                     attr("langfuse.observation.input", [{"role": "user", "content": c["prompt"]}]),
                     attr("langfuse.observation.output", {"role": "assistant", "content": c["answer"],
                                                          **({"thought_summary": c["thoughts"]} if c["thoughts"] else {})}),
                     attr("langfuse.observation.usage_details", usage)]
        if c["cost"] is not None:
            gen_attrs.append(attr("langfuse.observation.cost_details", {"total": c["cost"]}))
        gen_meta = {**c["meta"], "parsed_score": c["parsed"].get("score"), "parsed_level": c["parsed"].get("level")}
        gen_attrs += [attr(f"langfuse.observation.metadata.{k}", v) for k, v in gen_meta.items()]
        spans.append({"traceId": tid, "spanId": gid, "parentSpanId": root, "name": layer, "kind": 1,
                      "startTimeUnixNano": ns(c["start"]), "endTimeUnixNano": ns(c["end"]), "attributes": gen_attrs})
        if c["parsed"].get("score") is not None:
            # on the trace (no observationId), so the traces table shows confusion_score / diffusion_score columns
            scores.append({"id": uid("algo-score", key, layer), "traceId": tid, "name": f"{layer}_score",
                           "value": c["parsed"]["score"], "dataType": "NUMERIC", "environment": CFG["environment"],
                           "comment": c["parsed"].get("level"), "timestamp": c["end"]})
    return spans, scores


def post(url, auth, body, extra=None):
    req = urllib.request.Request(url, data=json.dumps(body).encode(), method="POST",
                                 headers={"Content-Type": "application/json", "Authorization": f"Basic {auth}",
                                          **(extra or {})})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--models", help="comma-separated labels (default: all)")
    args = ap.parse_args()
    host, auth = creds()
    groups = defaultdict(list)
    for c in [*gemini_calls(), *claude_cli_calls()]:
        if args.models and c["model_label"] not in args.models.split(","):
            continue
        groups[(c["model_label"], c["run"], c["variant"], c["program"])].append(c)
    n_calls = 0
    for key in sorted(groups):
        spans, scores = algo_trace(groups[key])
        post(f"{host}/api/public/otel/v1/traces", auth,
             {"resourceSpans": [{"resource": {"attributes": [attr("service.name", "aes-matmul")]},
                                 "scopeSpans": [{"scope": {"name": "aes-matmul"}, "spans": spans}]}]},
             {"x-langfuse-ingestion-version": "4"})
        for score in scores:
            post(f"{host}/api/public/scores", auth, score)
        n_calls += len(groups[key])
    print(f"sent {len(groups)} algo traces ({n_calls} calls) to Langfuse (environment {CFG['environment']})")


if __name__ == "__main__":
    main()
