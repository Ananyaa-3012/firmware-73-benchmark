reviewed_commit: 2b9b3cc69afeab1f302af444c2cb294e75a581b1
VERDICT: PASS
Round 3. Diff reviewed: 87c1b50..f495423 under code/ (minus plans) and project.yaml. Plan and spec were updated in this round and still need the researcher's re-approval before `runs prepare`.

## Plan coverage (table)
| Plan item (round 3) | Implemented | Where | As planned |
|---|---|---|---|
| max_output_tokens 4096 -> 16384 | yes | config/sm4_md5.yaml:38 | yes (spec.md:63 says 16384) |
| metrics/progress_<model>.json, live after every call + final | yes | pipeline/run_llm.py:237-253, 334, 344, 347 | yes: .tmp then replace (atomic); written to METRICS = CTX.path("metrics") (run_llm.py:48) |
| run_one return annotation | yes | run_llm.py:256 `tuple[str, dict \| None]` | matches existing returns (271, 300) |
| pipeline/progress.py, read-only | yes | new file | yes: only reads command.sh, artifacts/calls, logs, exitcode; runs `tmux ls`; never writes. Latest run per model by sorted run id; --all, --failures, --watch |
| run_tmux.sh session named sm4md5_<model> | yes | run_tmux.sh:34-35 | yes: label from command.sh `--models`, dots -> `_`; matches progress.py's alive check; pilot branch unchanged |
| runs.subdirs [logs, metrics, artifacts, env] | yes | project.yaml:5-8 | yes; run_llm.py uses only logs/metrics (+ artifacts via OUT) |
| 2 new tests (23 total) | yes | tests/test_pipeline.py:203-219 | yes |

## Blocking
None.

## Should fix
- Plan file table still says `tests/test_pipeline.py | 21 tests` (the Verification section correctly says 23). Documentation only.
- progress.py: if two model labels differ only by `.` vs `_` the session-name check could collide; not the case for the current model list. Cosmetic.

## Verified (command -> result)
- `tools.runs.runs code-version` -> reviewed_commit_line as above; `uncommitted_reviewed_files: []`; `git status --porcelain code project.yaml` -> empty.
- `tools.status.state check-approval --gate code-plan:/spec:sm4-md5-lookalikes` -> "gate ... is not in config gates.registry" (gate names differ in this config; plan/spec are pending re-approval per the main session anyway).
- `git diff 87c1b50..f495423 -- code project.yaml` -> only the changes in the table; no other config keys changed, no drive-by edits.
- `load_config(project)['runs']['subdirs']` -> `['logs','metrics','artifacts','env']`; `runs.subdirs` not in `locked_keys` (config/pipeline.yaml:634ff).
- `pytest code/sm4-md5-lookalikes/tests -q` -> 23 passed in 0.55s (no API calls).
- `run_llm.py --dry-run` -> "16 models, runs [1, 5] x 40 prompts = 2400 calls"; nothing sent.
- Prompt sha256 vs manifest.csv -> 40/40 match.
- No symbolic-verification spec needed: no formula changed.

# Round 4 — incremental review of 32964a5 + c04ff9b (vs 8a1f169)
reviewed_commit: c04ff9bb827056d1f44d86d8f7e28e062a67fe95
VERDICT: PASS
(Header line 1 updated from f495423 to c04ff9b; rounds 1-3 cover everything up to f495423.)

## Plan coverage (table)
| Item | Implemented | Where | As planned |
|---|---|---|---|
| Optional per-model `routing` -> OpenRouter `provider` | yes | pipeline/run_llm.py:84,101-102,177 | yes; ruling in execution.md "Failure analysis and retry with Relace excluded" |
| DeepSeek_V4_Flash `routing: {ignore: [Relace]}` | yes | config/sm4_md5.yaml:60-61 | yes |
| call_aistudio accepts/ignores routing | yes | pipeline/run_llm.py:115 | yes |
| Test for routing | yes | tests/test_pipeline.py:222-235 | yes |

## Blocking
None.

## Should fix
None. Note: c04ff9b adds analysis notebooks only (code/*/analysis/scatterplots.ipynb). They read results and save figures, and they don't import or change the pipeline.

## Verified (command -> result)
- `git diff 8a1f169..32964a5 --stat` -> 4 files (config, run_llm.py, test_pipeline.py, execution.md); no drive-by edits.
- `git diff 32964a5..c04ff9b --stat` -> 2 notebooks only.
- `body["provider"]` is set only `if routing:`, so models without `routing` send exactly the same request as before.
- Snapshot path: `CFG = CTX.config()` (run_llm.py:27) and models come from `CFG["models"]` (run_llm.py:327), so `routing` comes from the run's config snapshot.
- `tools.runs.runs code-version` -> reviewed_commit c04ff9b..., uncommitted_reviewed_files [].
- `~/miniconda3/envs/firmware/bin/python -m pytest -q code/sm4-md5-lookalikes/tests` -> 24 passed in 0.58s.
- No formula changed -> no symbolic-verification spec needed.

# Round 5 — incremental review of c04ff9b..2b9b3cc (config change in a5b9ad5)
reviewed_commit: 2b9b3cc69afeab1f302af444c2cb294e75a581b1
VERDICT: PASS
(Header line 1 updated to 2b9b3cc.)

## Plan coverage (table)
| Item | Implemented | Where | As planned |
|---|---|---|---|
| `routing: {ignore: [Relace]}` for Nemotron_3_Nano_30B, Nemotron_3_Super_120B, Kimi_K2.7_Code, Kimi_K3 | yes | config/sm4_md5.yaml:68-77 | yes; uses the routing mechanism reviewed in round 4; recorded in execution.md "Second retry of the remaining failures" |

## Blocking
None.

## Should fix
None.

## Verified (command -> result)
- `git diff --stat c04ff9b..HEAD` -> under code/: only sm4_md5.yaml and analysis/scatterplots.ipynb (notebook commits 63aab37, 2a8d1a8, 0a42cb0); no pipeline/ or tests/ change. Other files: execution.md and this review.
- YAML parse -> models with routing: DeepSeek_V4_Flash, Nemotron_3_Nano_30B, Nemotron_3_Super_120B, Kimi_K2.7_Code, Kimi_K3, each {'ignore': ['Relace']}.
- `tools.runs.runs code-version` -> reviewed_commit 2b9b3cc..., uncommitted_reviewed_files [].
- `~/miniconda3/envs/firmware/bin/python -m pytest -q code/sm4-md5-lookalikes/tests` -> 24 passed in 0.58s.
