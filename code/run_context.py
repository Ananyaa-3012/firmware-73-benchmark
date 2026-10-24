"""Route every output of a run into its run directory.

Runs are prepared with `tools.runs.runs prepare`, which creates the run directory
and snapshots the config; the researcher then runs the printed run.sh in their
own terminal, which sets RP_RUN_DIR. Project code never builds output paths
itself:

    from run_context import RunContext

    ctx = RunContext.from_env()
    cfg = ctx.config()                                  # the run's config snapshot
    torch.save(model.state_dict(), ctx.path("checkpoints") / "model.pt")
    ctx.log_metrics(step=epoch, loss=loss)              # per-step history
    ctx.save_final_metrics(l2_error=err, runtime_s=t)   # read into the experiment ledger
"""

from __future__ import annotations

import json
import os
from pathlib import Path
from typing import Any

import yaml

RUN_DIR_ENV = "RP_RUN_DIR"
MANIFEST_NAME = "run.json"


class RunContext:
    def __init__(self, run_dir: Path):
        self.run_dir = Path(run_dir)
        self.manifest = json.loads((self.run_dir / MANIFEST_NAME).read_text(encoding="utf-8"))
        self._project_root = self.run_dir.parents[len(Path(self.manifest["run_dir"]).parts) - 1]

    @classmethod
    def from_env(cls) -> "RunContext":
        run_dir = os.environ.get(RUN_DIR_ENV)
        if not run_dir:
            raise RuntimeError(f"{RUN_DIR_ENV} is not set — prepare the run with `tools.runs.runs prepare`, "
                               "then run the printed run.sh in your terminal")
        return cls(Path(run_dir))

    def config(self) -> dict[str, Any]:
        path = self._project_root / self.manifest["config_snapshot"]
        return yaml.safe_load(path.read_text(encoding="utf-8")) or {}

    def path(self, subdir: str) -> Path:
        if subdir not in self.manifest["subdirs"]:
            raise ValueError(f"unknown output dir {subdir!r}; configured: {self.manifest['subdirs']}")
        return self.run_dir / subdir

    def log_metrics(self, step: int, **metrics: float) -> None:
        with open(self.run_dir / self.manifest["metrics_history"], "a", encoding="utf-8") as fh:
            fh.write(json.dumps({"step": step, **metrics}) + "\n")

    def save_final_metrics(self, **metrics: float) -> None:
        path = self.run_dir / self.manifest["metrics_final"]
        path.write_text(json.dumps(metrics, indent=2) + "\n", encoding="utf-8")
