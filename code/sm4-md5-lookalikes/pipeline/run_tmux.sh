#!/usr/bin/env bash
# Start one detached tmux session per model, tmux_stagger_s seconds apart (config), so the models run in parallel
# without all hitting the APIs at the same moment.
#
# Counted runs (framework): one prepared run folder per model, each with its own run.sh
#   bash code/sm4-md5-lookalikes/pipeline/run_tmux.sh runs experiments/sm4-md5-lookalikes/runs/*/run.sh
# Pilot runs (outputs in code/sm4-md5-lookalikes/runs/pilot/, not counted):
#   bash code/sm4-md5-lookalikes/pipeline/run_tmux.sh pilot                    # all models in the config
#   bash code/sm4-md5-lookalikes/pipeline/run_tmux.sh pilot Kimi_K3 GPT_5_Nano  # only these
# Watch: tmux ls  |  tmux attach -t <session>  (detach: Ctrl-b then d)
# Stop:  tmux kill-session -t <session>   (starting again resumes: calls with an ok answer are skipped)
set -euo pipefail

EXP="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"                 # code/sm4-md5-lookalikes
PROJECT="$(cd "$EXP/../.." && pwd)"                                    # the project root
cfg() { sed -n "s/^$1: *\([^ #]*\).*/\1/p" "$EXP/config/sm4_md5.yaml"; }
PY="$(cfg python_llm)"                                                 # env with langfuse + requests + pyyaml
STAGGER_S="$(cfg tmux_stagger_s)"
MODE="${1:-}"; shift || true

start() {                                                               # start <session> <dir> <command>
    local session=$1 dir=$2 cmd=$3
    if tmux has-session -t "$session" 2>/dev/null; then echo "skip  $session (already running)"; return; fi
    tmux new-session -d -s "$session" -c "$dir" "$cmd; echo; echo \"finished (exit \$?) - press Enter to close\"; read"
    echo "start $session"
    sleep "$STAGGER_S"
}

case "$MODE" in
    runs)
        [ "$#" -gt 0 ] || { echo "give the prepared run.sh files"; exit 1; }
        for rs in "$@"; do
            run_dir="$(cd "$(dirname "$rs")" && pwd)"
            label="$(sed -n 's/.*--models[ =]\([^ ]*\).*/\1/p' "$run_dir/command.sh")"   # the run's model
            start "sm4md5_${label//./_}" "$PROJECT" "bash '$run_dir/run.sh'"            # session named after it
        done ;;
    pilot)
        if [ "$#" -gt 0 ]; then LABELS=("$@"); else
            mapfile -t LABELS < <("$PY" -c 'import yaml,sys; [print(m["label"]) for m in yaml.safe_load(open(sys.argv[1]))["models"]]' "$EXP/config/sm4_md5.yaml")
        fi
        for label in "${LABELS[@]}"; do
            start "sm4md5_pilot_${label//./_}" "$EXP" "$PY pipeline/run_llm.py --models $label"
        done ;;
    *)
        echo "usage: run_tmux.sh runs <run.sh>...   |   run_tmux.sh pilot [model labels]"; exit 1 ;;
esac
echo "tmux ls  to list,  tmux attach -t <session>  to watch"
