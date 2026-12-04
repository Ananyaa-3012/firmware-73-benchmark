#!/usr/bin/env bash
# Prepared by research-pipeline for run 20261204-082743-10 (sm4-md5-lookalikes).
# YOU run this, in your own terminal, on the machine you choose:
#     bash experiments/sm4-md5-lookalikes/runs/20261204-082743-10/run.sh
# It runs the experiment command saved verbatim in command.sh (from the
# project root) and records the log, the exit code, the git state and the
# environment inside this run's folder. When it finishes, tell Claude
# "run 20261204-082743-10 is done".
set -u
RUN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$RUN_DIR/../../../.." && pwd)"
cd "$PROJECT_ROOT"

export RP_RUN_DIR="$RUN_DIR"
export RP_CONFIG="$RUN_DIR/config.yaml"
export RP_RUN_ID="20261204-082743-10"

# Environment and git snapshot, taken where and when the run actually happens.
mkdir -p "$RUN_DIR/env"
{ python --version ; } > "$RUN_DIR/env/python.txt" 2>&1 || true
{ python -m pip freeze ; } > "$RUN_DIR/env/packages.txt" 2>&1 || true
{ nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv ; } > "$RUN_DIR/env/gpu.txt" 2>&1 || true
{ uname -a ; } > "$RUN_DIR/env/platform.txt" 2>&1 || true
{ git status --porcelain ; } > "$RUN_DIR/env/git_status.txt" 2>&1 || true
{ git rev-parse HEAD ; } > "$RUN_DIR/env/git_commit.txt" 2>&1 || true
{ git status --porcelain -- code ':(exclude)code/plans' ':(exclude,glob)code/**/*.progress.md' ; } > "$RUN_DIR/env/git_status_review.txt" 2>&1 || true

date "+%Y-%m-%dT%H:%M:%S%z" > "$RUN_DIR/logs/started"
bash "$RUN_DIR/command.sh" 2>&1 | tee "$RUN_DIR/logs/stdout.log"
status=${PIPESTATUS[0]}
echo "$status" > "$RUN_DIR/logs/exitcode"
echo
echo "Run 20261204-082743-10 finished with exit code $status. Tell Claude it's done."
