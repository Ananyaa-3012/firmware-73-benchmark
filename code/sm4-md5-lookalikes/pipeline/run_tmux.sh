#!/usr/bin/env bash
# Start one detached tmux session per model (run_llm.py --models <label>), 2 s apart, so the models run in
# parallel without all hitting the APIs at the same moment. Each session's output also goes to
# runs/pilot/logs/run_llm_<label>.log (written by run_llm.py itself).
#
# Usage:  bash code/sm4-md5-lookalikes/pipeline/run_tmux.sh            # all 16 models in the config
#         bash code/sm4-md5-lookalikes/pipeline/run_tmux.sh Kimi_K3 GPT_5_Nano   # only these
# Watch:  tmux ls                       list the sessions
#         tmux attach -t sm4md5_Kimi_K3   look at one (detach again: Ctrl-b then d)
# Stop:   tmux kill-session -t sm4md5_Kimi_K3      (re-running later resumes: finished calls are skipped)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
PY="$HOME/miniconda3/envs/firmware/bin/python"          # has langfuse, requests, pyyaml
STAGGER_S=2                                             # seconds between two session starts

# Model labels: the ones given on the command line, or every model in the config
if [ "$#" -gt 0 ]; then
    LABELS=("$@")
else
    mapfile -t LABELS < <("$PY" -c 'import yaml; [print(m["label"]) for m in yaml.safe_load(open("config/sm4_md5.yaml"))["models"]]')
fi

for label in "${LABELS[@]}"; do
    session="sm4md5_${label//./_}"                      # tmux names may not contain "." -> "_"
    if tmux has-session -t "$session" 2>/dev/null; then
        echo "skip  $session (already running)"
        continue
    fi
    tmux new-session -d -s "$session" -c "$ROOT" \
        "$PY pipeline/run_llm.py --models $label; echo; echo 'finished (exit '\$?') - press Enter to close'; read"
    echo "start $session"
    sleep "$STAGGER_S"
done
echo "tmux ls  to list,  tmux attach -t <session>  to watch"
