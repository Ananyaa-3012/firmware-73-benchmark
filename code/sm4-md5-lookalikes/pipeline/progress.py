#!/usr/bin/env python3
"""Live progress of the sm4-md5-lookalikes LLM runs — read-only (never writes into a run folder).

For the latest run of each model (experiments/sm4-md5-lookalikes/runs/<run-id>/; --all for every run) shows: calls answered vs.
expected, ok / failed / truncated, retries and key switches (from the log), last activity, whether the model's
tmux session is still alive, and an estimated time to finish. With --failures, lists every failed / truncated call.

Usage:  python code/sm4-md5-lookalikes/pipeline/progress.py              # one table
        python code/sm4-md5-lookalikes/pipeline/progress.py --watch 60   # refresh every 60 s (Ctrl-C to stop)
        python code/sm4-md5-lookalikes/pipeline/progress.py --failures   # also list failed / truncated calls
"""
import argparse
import csv
import json
import re
import subprocess
import time
from datetime import datetime, timezone
from pathlib import Path

import yaml

EXP_CODE = Path(__file__).resolve().parents[1]                         # code/sm4-md5-lookalikes/
PROJECT = EXP_CODE.parents[1]
RUNS = PROJECT / "experiments" / "sm4-md5-lookalikes" / "runs"
CFG = yaml.safe_load((EXP_CODE / "config" / "sm4_md5.yaml").read_text())
N_PROMPTS = sum(1 for _ in csv.DictReader(open(EXP_CODE / CFG["prompts_dir"] / "manifest.csv")))


def tmux_alive() -> set:
    """Names of the running tmux sessions (empty if tmux is not running)."""
    r = subprocess.run(["tmux", "ls", "-F", "#{session_name}"], capture_output=True, text=True)
    return set(r.stdout.split()) if r.returncode == 0 else set()


def model_of(run_dir: Path) -> str | None:
    """The model label a prepared run was made for (from its command.sh: --models <label>)."""
    m = re.search(r"--models[ =](\S+)", (run_dir / "command.sh").read_text())
    return m.group(1) if m else None


def one_run(run_dir: Path, sessions: set) -> dict:
    """Progress numbers for one run folder."""
    label = model_of(run_dir)
    model = next((m for m in CFG["models"] if m["label"] == label), {})
    expected = (model.get("runs") or CFG["runs"]) * N_PROMPTS
    status, failures, times = {}, [], []
    for f in (run_dir / "artifacts" / "calls").glob("*/run*/*.json"):
        try:
            j = json.loads(f.read_text())
        except (OSError, json.JSONDecodeError):
            continue                                                    # being written right now
        st = j.get("status", "?")
        status[st] = status.get(st, 0) + 1
        if j.get("finished_utc"):
            times.append(datetime.fromisoformat(j["finished_utc"]))
        if st != "ok":
            failures.append({"model": label, "run": j.get("run"), "prompt": j.get("prompt_file"), "status": st,
                             "http": j.get("http"), "error": str(j.get("error", ""))[:120]})
    log = run_dir / "logs" / f"run_llm_{label}.log"
    text = log.read_text(errors="replace") if log.is_file() else ""
    done = sum(status.values())
    rate = None
    if len(times) >= 2:
        span = (max(times) - min(times)).total_seconds()
        rate = (len(times) - 1) / span if span > 0 else None            # calls per second
    last = max(times) if times else None
    return {
        "model": label, "run_id": run_dir.name, "done": done, "expected": expected,
        "ok": status.get("ok", 0), "failed": status.get("failed", 0), "truncated": status.get("truncated", 0),
        "retries": text.count("failed (") , "key_switches": text.count("switching to"),
        "last": last, "alive": f"sm4md5_{label.replace('.', '_')}" in sessions or f"sm4md5_{run_dir.name}" in sessions,
        "finished": (run_dir / "logs" / "exitcode").is_file(),
        "eta_min": (expected - done) / rate / 60 if rate and done < expected else None, "failures": failures,
    }


def show(rows: list, with_failures: bool) -> None:
    now = datetime.now(timezone.utc)
    print(f"\nsm4-md5-lookalikes — {datetime.now():%Y-%m-%d %H:%M:%S}   ({RUNS.relative_to(PROJECT)})")
    print(f"{'model':<24}{'done':>11}{'ok':>6}{'fail':>6}{'trunc':>6}{'retry':>6}{'keysw':>6}  {'last call':>10}  {'state':<9}{'eta':>8}")
    tot = {"done": 0, "expected": 0, "ok": 0, "failed": 0, "truncated": 0}
    for r in sorted(rows, key=lambda r: r["model"] or ""):
        for k in tot:
            tot[k] += r[k]
        ago = f"{int((now - r['last']).total_seconds() // 60)} min ago" if r["last"] else "-"
        state = "done" if r["finished"] else ("running" if r["alive"] else "STOPPED")
        eta = f"{r['eta_min']:.0f} min" if r["eta_min"] is not None else "-"
        print(f"{r['model']:<24}{r['done']:>5}/{r['expected']:<5}{r['ok']:>6}{r['failed']:>6}{r['truncated']:>6}"
              f"{r['retries']:>6}{r['key_switches']:>6}  {ago:>10}  {state:<9}{eta:>8}")
    pct = 100 * tot["done"] / tot["expected"] if tot["expected"] else 0
    print(f"{'TOTAL':<24}{tot['done']:>5}/{tot['expected']:<5}{tot['ok']:>6}{tot['failed']:>6}{tot['truncated']:>6}"
          f"   ({pct:.0f}% of calls answered)")
    if with_failures:
        fails = [f for r in rows for f in r["failures"]]
        print(f"\n{len(fails)} failed / truncated calls:")
        for f in fails:
            print(f"  {f['model']:<22} run{f['run']}  {f['prompt']:<48} {f['status']:<9} http={f['http']}  {f['error']}")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--watch", type=int, help="refresh every N seconds")
    ap.add_argument("--failures", action="store_true", help="list every failed / truncated call")
    ap.add_argument("--all", action="store_true", help="every run folder, not only the latest run of each model")
    a = ap.parse_args()
    while True:
        sessions = tmux_alive()
        latest = {}                                                     # model -> its most recent run folder
        for d in sorted(RUNS.iterdir()):                                # run ids sort by preparation time
            if (d / "command.sh").is_file():
                latest[model_of(d)] = d
        dirs = sorted(RUNS.iterdir()) if a.all else latest.values()
        rows = [one_run(d, sessions) for d in dirs if (d / "command.sh").is_file()]
        show(rows, a.failures)
        if not a.watch:
            return 0
        time.sleep(a.watch)


if __name__ == "__main__":
    raise SystemExit(main())
