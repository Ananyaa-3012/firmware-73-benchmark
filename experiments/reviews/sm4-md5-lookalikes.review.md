reviewed_commit: 67a293e30d26e5adf5d18886df5f0a7682152c1c
VERDICT: PASS
Round 7: diff b5f35fe..67a293e under code/ (minus plans): one commit, e418109 (Opus 5 included in the report and analysis; smoke run folders skipped; Opus 5 NOTES text). Earlier rounds kept below.

## Plan coverage (table)
| Change | Where | As intended? |
|---|---|---|
| Claude_Opus_5 removed from EXCLUDE | analysis/scatterplots.ipynb (EXCLUDE cell); tables.py:22 already without it | Yes. Its old run `Claude_Opus_5` has only 4 calls, all `status: failed`, so the `status != "ok"` filter drops them. Only `Claude_Opus_5_sysprompt` contributes. |
| Skip run folders with "smoke" in the name | tables.py:51, scatterplots.ipynb (loop cell) | Yes. `Claude_Opus_5_smoke` has 2 ok calls, and both are byte-identical (`cmp`) to the same files in `Claude_Opus_5_sysprompt`, so without the filter they would be counted twice. |
| NOTES text for Claude_Opus_5 | report/layout.py:139-146 | Text only. "22 of 24 points" matches the data: sysprompt has 47 of 48 calls (SM4_third ir_stripped diffusion is missing), and SM4_first ir_stripped confusion is `ok` but finish=content_filter with truncated text and no parseable score, so `between(0,1)`/`dropna` drop it. That leaves 22 complete points. |

## Blocking
None.

## Should fix
- Calls cut off by the content filter are saved as `status: ok` with `finish: content_filter` (for example SM4_first ir_stripped confusion, and MD5_real asm_stripped confusion in the log). They are kept out only because no score can be parsed. A truncated answer that still contains a parseable score would be counted. Consider also filtering on `finish == "stop"` in tables.py and the notebook.
- I did not recompute the gap numbers in the NOTES text (ArithOnly about -0.20, SameCFG about -0.11, 0.62 vs 0.93). They are report prose and should be checked against `scores_long.csv` when the report is regenerated.

## Verified (command -> result)
- `check-approval --gate spec:sm4-md5-lookalikes` -> approved 2026-12-04T08:37:44; `--gate code-plan:sm4-md5-lookalikes` -> approved 2026-12-04T08:37:54.
- `runs code-version` -> reviewed_commit 67a293e…, uncommitted_reviewed_files [].
- `git diff --stat b5f35fe..HEAD -- code/` -> 3 files (notebook, layout.py, tables.py), +12/-4; no drive-by edits.
- `~/miniconda3/envs/firmware/bin/python -m pytest -q code/sm4-md5-lookalikes/tests` -> 31 passed in 0.74s. (With the framework env: 20 passed, 11 errors, ModuleNotFoundError urllib3, an environment issue, as in earlier rounds.)
- `py_compile layout.py tables.py` -> ok; notebook JSON loads (32 cells).
- Call counts by (model, status): Claude_Opus_5 -> 4 failed; Claude_Opus_5_smoke -> 2 ok; Claude_Opus_5_sysprompt -> 47 ok.
- `cmp` of the 2 smoke call files against the sysprompt copies -> identical.
- Other readers of run folders: only report/trace_snippets.py has no smoke filter. It looks up the files for specific quotes, so a duplicate does not change any count.
- No evaluation, scoring or pipeline code changed. Outputs still go under reports/ as before.

---
Hashes re-pinned 2026-12-14 after a message-only history rewrite (trees verified identical).
Round: fixes for the previous FAIL, diff 3df2371..b5f35fe under code/ (minus plans). Previous rounds kept below.

## Plan coverage (table)
| Previous blocking item | Fix | Where | Resolved |
|---|---|---|---|
| Hardcoded system prompt | per-model config key `system_prompt`, set only on Claude_Opus_5 | config/sm4_md5.yaml:88-91; run_llm.py call_openrouter(system=None), msgs.insert(0, system) only if set; call_with_retry passes model.get("system_prompt") | yes |
| Applied to every OpenRouter model / unlogged deviation | opt-in per model; aistudio raises ValueError if set; Ruling logged | run_llm.py call_aistudio; experiments/sm4-md5-lookalikes/execution.md:153-154 | yes |
| Should fix: test default vs set | test_openrouter_system_prompt_only_when_set, test_only_opus_has_a_system_prompt | tests/test_pipeline.py:238-259 | yes |

## Blocking
None.

## Should fix
- Claude_Opus_5 results with the system prompt are not comparable with the other models (no system prompt). The write-up must flag them as such, and keep them apart from any earlier Opus 5 runs made without it (the Ruling records this as a deviation from spec).
- Carried over: record the report scripts' output folder in COMMANDS.md.

## Verified (command -> result)
- `tools.runs.runs code-version` -> reviewed_commit b5f35fe45815fc2c29bb6487652d2184b1cae18d; uncommitted_reviewed_files [].
- `git diff --stat 3df2371..HEAD` -> config/sm4_md5.yaml, pipeline/run_llm.py, tests/test_pipeline.py, execution.md only; no drive-by changes. Existing test stubs changed only to accept the new argument.
- Logic: with no `system_prompt` the request body is `[{"role":"user",...}]`, the same as before 2026-12-14. The new test asserts this, along with the system-first order when the key is set.
- `~/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 31 passed in 0.77s.
- `grep Ruling execution.md` -> line 153-154 entry (researcher, 2026-12-14, Opus 5 only).

---
VERDICT: FAIL
Round: diff 3b8bd23228f3..3df2371 under code/ (minus plans). Previous rounds kept below.

## Plan coverage (table)
| Change | Where | In approved plan/spec? |
|---|---|---|
| OpenRouter system message before user prompt | pipeline/run_llm.py:98-99 | No. Spec/plan send user prompt only; no Ruling entry exists (no *.progress.md found; grep "Ruling"/"system" in plan, spec, execution.md -> nothing) |
| report/tables.py, trace_snippets.py, quotes.tsv, new layout.py | report/ | Analysis-only: read run folders + config, write under argv output dir; no API calls, no run outputs touched |
| scatterplots.ipynb figure fixes (legend, label de-dup, y-range) | analysis/scatterplots.ipynb | Analysis-only |

## Blocking
1. Hardcoded system prompt (CODING_STANDARDS §1, config-only values). The string is a literal inside `call_openrouter`, so it is not a config key and is not recorded in the run's config snapshot. Fix: move to a config key (e.g. `providers.openrouter.system_prompt`, default null = no system message), and only add the system message when set; enable it via the smoke-test run's settings.
2. Fairness / unlogged deviation. As written, it applies unconditionally to every OpenRouter model on every future run, so new runs would differ from all existing runs (no system prompt) in more than the variable under test. Needs a `Ruling:` entry in the plan progress record (researcher's deliberate change, smoke test Claude_Opus_5 --limit 2) and, after the run, a note in experiments/sm4-md5-lookalikes/execution.md that it deviates from the approved spec. Making it opt-in (item 1) resolves the fairness part.

## Should fix
- Report scripts write to a path given on the command line rather than through run_context.py. Acceptable for write-up code that sits outside runs, but record the output dir used in COMMANDS.md.
- Add a test that the default config sends no system message (and that it is sent when the key is set).

## Verified (command -> result)
- `tools.runs.runs code-version` -> reviewed_commit 3df237194a2f9e45b2eebeffc497fe55857f4ed7; uncommitted_reviewed_files [].
- `check-approval --gate code-plan:sm4-md5-lookalikes` / `spec:sm4-md5-lookalikes` -> approved (2026-12-04).
- `git diff --stat 3b8bd23228f3..HEAD -- code/` -> 6 files: run_llm.py (+2/-1), report/{layout.py new, quotes.tsv, tables.py, trace_snippets.py}, analysis/scatterplots.ipynb. No other pipeline/config/evaluator changes.
- `grep open(/write_text/to_csv report/*.py` -> reads runs + config/sm4_md5.yaml, writes only under OUT=argv; no network calls.
- `~/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 29 passed in 0.87s. (With the framework env Python: 19 passed, 10 errors, ModuleNotFoundError urllib3, an environment issue, not code.)
- No formula changes; no symbolic_verification spec applicable.

---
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

# Round 4 — incremental review of 36202e6 + 74a05f8 (vs 8a1f169)
reviewed_commit: 74a05f833d9f8013e98ec6870c2f9ea625ba4b25
VERDICT: PASS
(Header line 1 updated from f495423 to 74a05f8; rounds 1-3 cover everything up to f495423.)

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
None. Note: 74a05f8 adds analysis notebooks only (code/*/analysis/scatterplots.ipynb). They read results and save figures, and they don't import or change the pipeline.

## Verified (command -> result)
- `git diff 8a1f169..36202e6 --stat` -> 4 files (config, run_llm.py, test_pipeline.py, execution.md); no drive-by edits.
- `git diff 36202e6..74a05f8 --stat` -> 2 notebooks only.
- `body["provider"]` is set only `if routing:`, so models without `routing` send exactly the same request as before.
- Snapshot path: `CFG = CTX.config()` (run_llm.py:27) and models come from `CFG["models"]` (run_llm.py:327), so `routing` comes from the run's config snapshot.
- `tools.runs.runs code-version` -> reviewed_commit 74a05f8..., uncommitted_reviewed_files [].
- `~/miniconda3/envs/firmware/bin/python -m pytest -q code/sm4-md5-lookalikes/tests` -> 24 passed in 0.58s.
- No formula changed -> no symbolic-verification spec needed.

# Round 5 — incremental review of 74a05f8..ea61ce6 (config change in 164a202)
reviewed_commit: ea61ce62582d73644847ba16817f6f51adc964e4
VERDICT: PASS
(Header line 1 updated to ea61ce6.)

## Plan coverage (table)
| Item | Implemented | Where | As planned |
|---|---|---|---|
| `routing: {ignore: [Relace]}` for Nemotron_3_Nano_30B, Nemotron_3_Super_120B, Kimi_K2.7_Code, Kimi_K3 | yes | config/sm4_md5.yaml:68-77 | yes; uses the routing mechanism reviewed in round 4; recorded in execution.md "Second retry of the remaining failures" |

## Blocking
None.

## Should fix
None.

## Verified (command -> result)
- `git diff --stat 74a05f8..HEAD` -> under code/: only sm4_md5.yaml and analysis/scatterplots.ipynb (notebook commits 7cca170, 88290e2, dcd5cb4); no pipeline/ or tests/ change. Other files: execution.md and this review.
- YAML parse -> models with routing: DeepSeek_V4_Flash, Nemotron_3_Nano_30B, Nemotron_3_Super_120B, Kimi_K2.7_Code, Kimi_K3, each {'ignore': ['Relace']}.
- `tools.runs.runs code-version` -> reviewed_commit ea61ce6..., uncommitted_reviewed_files [].
- `~/miniconda3/envs/firmware/bin/python -m pytest -q code/sm4-md5-lookalikes/tests` -> 24 passed in 0.58s.

# Round 6 — incremental review of ea61ce6..208f988
reviewed_commit: 208f988d2df4aff5ac47f0a6c29af7766c363a62
VERDICT: PASS
(Header line 1 updated from ea61ce6 to 208f988. Rounds 1-5 cover everything up to ea61ce6.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| `routing: {ignore: [Relace]}` for DeepSeek_V4_Pro (c51eb3e) | yes | config/sm4_md5.yaml:62-63 | yes. Uses the routing mechanism reviewed in round 4, as for the models in round 5. The researcher decided on 2026-12-04 to retry V4 Pro's 28 failed calls without Relace. |
| Scatter notebook (6dcea0e, 9a466f1, 26884ad, accaafb, 208f988) | yes | analysis/scatterplots.ipynb | Analysis only. It reads run outputs and writes PNGs/GIFs under `OUT = ROOT / "reports/sm4-md5-lookalikes/figures/scatter"`. It is not imported by the pipeline. |

## Blocking
None.

## Should fix
- Record the V4 Pro Relace exclusion in experiments/sm4-md5-lookalikes/execution.md, next to the round-5 retry entry, if it is not there yet.
- Gate check: `check-approval --gate spec:sm4-md5-lookalikes` (and `code-plan:`) returns "not in config gates.registry". The registry keys are templated (`"spec:{exp}"`), and state.json holds the expanded names `spec:sm4-md5-lookalikes` and `code-plan:sm4-md5-lookalikes`. This looks like a template-expansion problem in the CLI, not missing approvals. It was not verified through the tool.

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: 208f988d2df4aff5ac47f0a6c29af7766c363a62`, `uncommitted_reviewed_files: []`.
- `git diff --stat ea61ce6..HEAD -- code (minus plans/progress)` -> only config/sm4_md5.yaml (+2/-1) and analysis/scatterplots.ipynb. Excluding analysis/, only the config file changed.
- `git diff ea61ce6..HEAD -- config/` -> the only change is the DeepSeek_V4_Pro entry gaining `routing: {ignore: [Relace]}`.
- Notebook diff grep for savefig/write/open -> outputs only to OUT (reports/.../figures/scatter) via savefig and PillowWriter. No pipeline code is touched.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 24 passed in 0.68s.

# Round 7 — incremental review of 208f988..93d9e35
reviewed_commit: 93d9e35587edb83b3199fa04c3b93cfd502a9d72
VERDICT: PASS
(Header line 1 updated from 208f988 to 93d9e35. Rounds 1-6 cover everything up to 208f988.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| Kimi_K2.7_Code routing becomes `{ignore: [Relace, SiliconFlow]}` (93d9e35) | yes | config/sm4_md5.yaml:75-76 | yes. Same routing mechanism as rounds 4-6. The researcher decided this on 2026-12-04 because SiliconFlow caps output at 8192 tokens. |
| project.yaml id_format commits (8f2d047, dc2e42d, 10b8cd1, 45c6aa5, f7e4f5f) | n/a | project.yaml | Not under review paths. The net diff 208f988..HEAD shows no project.yaml change (the id_format was restored). |

## Blocking
None.

## Should fix
- If execution.md doesn't record the SiliconFlow exclusion for Kimi_K2.7_Code yet, add it there.

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: 93d9e35587edb83b3199fa04c3b93cfd502a9d72`, `uncommitted_reviewed_files: []`.
- `git diff --stat 208f988..HEAD -- code (minus plans/progress)` -> only config/sm4_md5.yaml (+1/-1).
- `git diff 208f988..HEAD -- config/` -> the only change is the Kimi_K2.7_Code routing line.
- `git diff --stat 208f988..HEAD` (whole repo) -> config, review file, execution.md. No net project.yaml change.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 24 passed in 0.58s.

# Round 8 — incremental review of 93d9e35..c5d61c9
reviewed_commit: c5d61c9014bfc4ccd1e97ee6dc9162c7126d4a91
VERDICT: PASS
(Header line 1 updated from 93d9e35 to c5d61c9. Rounds 1-7 cover everything up to 93d9e35.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| DeepSeek_V4_Pro routing becomes `{ignore: [Relace, SiliconFlow]}` (c5d61c9) | yes | config/sm4_md5.yaml:62-63 | yes. Same routing mechanism as rounds 4-7. The researcher decided this on 2026-12-04 and it is logged in execution.md. |
| Notebook now includes DeepSeek_V4_Pro (a271efb): EXCLUDE = {Gemma4_26B, Gemma4_31B} | yes | analysis/scatterplots.ipynb | Analysis only |
| Ladder GIFs keep earlier variants faded and label points with values only (3018571, 3cff64a) | yes | analysis/scatterplots.ipynb | Analysis only. Output paths are unchanged (no new savefig/save/open targets in the diff). |
| project.yaml id_format commits (e732c5a, 604925c) | n/a | project.yaml | No net change 93d9e35..HEAD |

## Blocking
None.

## Should fix
None.

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: c5d61c9014bfc4ccd1e97ee6dc9162c7126d4a91`, `uncommitted_reviewed_files: []`.
- `git diff --stat 93d9e35..HEAD` -> notebook, config (+1/-1), review file, execution.md. No project.yaml change and no other code.
- `git diff 93d9e35..HEAD -- config/` -> the only change is the DeepSeek_V4_Pro routing line.
- Notebook diff grep for EXCLUDE/savefig/save/open -> only the EXCLUDE change. No new output targets.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 24 passed in 0.61s.

# Round 9 — incremental review of c5d61c9..10489a3 (6b6d645, 5cbb835, d31a0c6, 10489a3)
reviewed_commit: 10489a3af8ff25e8ae7d46a7869c9e5f3a0d4b0b
VERDICT: PASS
(Header line 1 updated from c5d61c9 to 10489a3. Rounds 1-8 cover everything up to c5d61c9. Logged in execution.md as a deviation chosen by the researcher, 2026-12-09.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| 3 Claude models (Haiku/Sonnet/Opus 5.5), openrouter, family Claude, runs 1 (6b6d645) | yes | config/sm4_md5.yaml:84-88 | yes. The schema matches run_llm.py (label/provider/model_id/family/rpm/runs; routing is optional via .get). `--models` matches exact labels (run_llm.py:334). |
| report/ helpers (5cbb835) | yes | report/tables.py, trace_snippets.py, quotes.tsv | Researcher's analysis scripts. Not imported by the pipeline. |
| MD5_real reference: Makefile + embench_md5/ (d31a0c6) | yes | MD5_real/Makefile, embench_md5/ | yes. The sources are byte-identical to the benchmark's Embench copy. Built with gcc 13.3 -O3, like SM4_real. |
| `references: [MD5_real]`, MD5_real_O3 in programs (10489a3) | yes | config/sm4_md5.yaml:8-9 | yes |
| build_extract.sh builds SM4_<v> + references, checks the MD5_real exit code is 0, takes the prompt count from the config, and fails on a changed existing prompt | yes | pipeline/build_extract.sh | yes, see notes below |
| extract_asm.py / lift_ir.py select binaries from config programs | yes | extract_asm.py:108, lift_ir.py:102 | yes |
| run_llm.py `--programs` via select_rows() | yes | run_llm.py:307-311, 327, 334 | yes. It filters by program, then applies --limit. |
| 3 new tests | yes | tests/test_pipeline.py:238-260 | yes |

## Specific checks
1. **Prompt-unchanged guard:** the manifest header is `file,program,view,layer,chars,sha256`, so $1 = file and $6 = sha256 are correct. File names contain no commas or quotes. The awk keeps the old sha per file and prints new rows whose file existed before with a different sha, so the logic is right for its purpose. Edge cases:
   (a) With no previous manifest, the temp file is empty. `NR==FNR` is then true for the new manifest too, so the check passes vacuously. That is acceptable on a first build.
   (b) An old prompt that disappears is not reported by this check. The count check only partly covers that case.
2. **Binary selection:** `CFG["programs"]` lists the same 5 SM4_*_O3 names the old glob found. The output file names are per binary, so the ordering change does not matter. Missing binaries are still skipped silently, as before.
3. **MD5_real function set:** I built into the scratchpad (`make -C MD5_real BIN=<tmp>/u BIN_S=<tmp>/s all`), not into data/. Its `nm --defined-only` T/t list is **identical** to that of ~/Research/firmware/Dataset/binaries_unstripped/md5sum_O3_unstripped (`diff` empty, 22 symbols). The binary exits 0. `git status` was clean afterwards.
4. **our_functions():** it drops only the 7 CRT start-up symbols. For MD5 it therefore keeps the Embench harness: benchmark, benchmark_body.*, warm_caches, initialise_benchmark, initialise_board, start/stop_trigger, verify_benchmark, the *_beebs heap helpers and main. The benchmark's md5sum binary had the same functions, so this matches the benchmark input. However, it goes beyond a strict reading of "our functions only". -> Should fix (document).
5. **Notebook:** every plot iterates `VARIANTS` and `NAME`, which are fixed to the 5 SM4 programs, and nothing indexes them by values taken from the data. MD5_real_O3 rows will therefore be silently left out rather than crash the notebook. I agree this is a non-blocking follow-up.

## Blocking
None.

## Should fix
- Record in execution.md that MD5_real prompts include the Embench harness functions (they are also in the benchmark's md5sum binary), as a caveat on "our functions only".
- Notebook: add MD5_real_O3 to VARIANTS/NAME when the baseline is plotted. Until then it is silently absent.
- Before the Claude runs: run_llm sends temperature 0.2 + top_p 1 + reasoning enabled. Anthropic does not accept non-default temperature with extended thinking. Make one `--limit 1` call per Claude model and check whether OpenRouter rejects the request or silently drops temperature or reasoning. If either is dropped, log it as a deviation, because the record's `settings` field would otherwise misstate the sampling.
- Optional: make the prompt guard also fail when an old prompt disappears.

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: 10489a3af8ff25e8ae7d46a7869c9e5f3a0d4b0b`, `uncommitted_reviewed_files: []`.
- `git diff --stat c5d61c9..HEAD` -> MD5_real/Makefile, embench_md5/*, config, pipeline/{build_extract.sh, build_prompts.py (docstring), extract_asm.py, lift_ir.py, run_llm.py}, tests, report/*, notebook, review file, execution.md. No project.yaml change and no other code.
- `cmp` of the 8 embench_md5 files against ~/Research/firmware/Dataset/firmware_codes/embench-iot (src/md5sum, support/, config/native/boards/default) -> all identical.
- MD5_real scratch build: gcc 13.3.0, exit 0. `nm` T/t list diff vs md5sum_O3_unstripped -> empty.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 27 passed in 0.58s.

# Round 10 — incremental review of 10489a3..5565169 (6f43149: MD5_real build outputs + 8 prompts)
reviewed_commit: 556516994e16d9ce43f68a4402eefb0b4a6e99f1
VERDICT: FAIL
(Header lines 1-2 updated to 5565169 / FAIL, so that the file's first verdict line reflects this round.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| MD5_real binaries, ASM, IR (6f43149) | yes | data/bin, data/asm, data/ir `*/MD5_real_O3*` | **no**: the stripped IR contains an algorithm name (see Blocking) |
| 8 MD5_real_O3 prompts + 8 manifest rows | yes | prompts/, prompts/manifest.csv:42-49 | additions only. The sha256 values match. |
| project.yaml id_format commits (5fd1db1, 5565169) | n/a | project.yaml | no net change |

## Blocking
1. **The algorithm name leaks into the stripped MD5 inputs.** `assert()` in Embench's beebsc.c embeds `__FILE__`. Because the Makefile compiles `../embench_md5/support/beebsc.c`, the string "md5" ends up in the binary's .rodata:
   `data/ir/stripped/MD5_real_O3.ll:14: @global_var_21a8 = constant [32 x i8] c"../embench_md5/support/beebsc.c\00"`
   The same line is in `prompts/MD5_real_O3__ir_stripped__confusion.txt:60` and `__ir_stripped__diffusion.txt:40` (and in the unstripped IR prompts). `strings data/bin/stripped/MD5_real_O3` shows it too.
   This breaks the spec's held-fixed rule: "No algorithm name appears in the stripped inputs or stripped prompts". The benchmark's own `md5sum_O3_stripped` has `/home/meishtypande/.../embench-iot/support/beebsc.c` instead, which contains no "md5". So this is a difference from the benchmark input, not something inherited from it. The stripped ASM is clean (0 hits).
   Fix (implementer): stop the source path from naming the algorithm. Either rename `embench_md5/` to a neutral name, or add `-fmacro-prefix-map=` to MD5_real's CFLAGS. Do not use -DNDEBUG, which would change the code. Then rebuild the 8 MD5 prompts. The 40 SM4 prompts are unaffected, and the prompt-unchanged guard does not check new rows. The round-9 review missed this: I checked only the `nm` function set, not the strings.
2. **No test catches it.** The spec says the no-name rule is "checked case-insensitively by the tests". tests/test_pipeline.py has no such scan covering MD5_real_O3 and the names md5/sms4/sm4/lucifer/sbox/`_at_`, and all 27 tests pass with the leak present. Add a test over `prompts/*_stripped__*.txt` and `data/{asm,ir}/stripped/*`.

## Should fix
- **Function coverage differs between views** (our_functions() = 15 functions):
  - unstripped IR: 15/15;
  - stripped IR: 14/15, missing 0x1580 `benchmark_body.constprop.0` (present in the stripped ASM as FUN_00101580);
  - ASM, both views: 13/15, missing the thunks `warm_caches` (0x17e0) and `benchmark` (0x17f0).
  
  `md5` itself is present in all four. The spec says functions missed in stripped binaries are added from the unstripped twin's addresses. That is evidently not happening for RetDec's stripped IR here (SM4 programs had 5/5 in both). Either add the missing function or record the gap in execution.md.
- The round-9 should-fixes still stand (Claude temperature+reasoning probe, notebook VARIANTS).

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: 556516994e16d9ce43f68a4402eefb0b4a6e99f1`, `uncommitted_reviewed_files: []`.
- `git diff --numstat --diff-filter=MDR 10489a3..HEAD` -> only manifest.csv (+8/-0), review file and execution.md. All code changes are additions.
- `git show 10489a3:.../manifest.csv | cmp - <(head -41 manifest.csv)` -> identical (header + 40 old rows). `git diff --quiet 10489a3..HEAD` on the 40 old prompt files -> no change.
- Manifest sha256 vs `sha256sum` of each file (after stripping the CSV's CRLF) -> all 48 match. The manifest has 49 lines.
- `grep -ciE 'md5|sms4|sm4|lucifer|sbox|_at_'` -> stripped ASM 0; stripped IR 1 and the two stripped IR prompts 1 each, all on the `embench_md5` path.
- `grep -c '^define'` on the MD5 IR -> unstripped 15, stripped 14. `our_functions(data/bin/unstripped/MD5_real_O3)` -> 15. ASM labels -> 13 in both views.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 27 passed in 0.58s.

# Round 11 — review of 5565169..8db8a94 (caf0648, 2a1cf0d, 8db8a94)
reviewed_commit: 8db8a94323e31167758c9e006d5261a7f7ab237b
VERDICT: PASS
(Header lines 1-2 updated to 8db8a94 / PASS.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| Round-10 blocking 1: embench_md5 -> embench_iot, Makefile `E` updated (caf0648) | yes | MD5_real/Makefile:4,12, embench_iot/* | yes. All 8 source files are git renames at 100% similarity, so no code changed. |
| Round-10 blocking 2: test for algorithm names in stripped inputs/prompts (caf0648) | yes | tests/test_pipeline.py:263-273 | yes. It scans data/asm/stripped, data/ir/stripped and prompts/*_stripped__*, asserts that MD5_real_O3 is included, and uses the pattern md5/sms4/sm4/lucifer/sbox/`@…_at_<hex>`, case-insensitive. |
| Claude entries = matrix versions Haiku 4.5 / Sonnet 5 / Opus 5, runs 1 (2a1cf0d) | yes | config/sm4_md5.yaml:84-88, test updated | yes. Logged in execution.md. The 5.5 pilot answers are kept out of the results. |
| MD5_real rebuild (8db8a94) | yes | data/bin/*/MD5_real_O3, data/ir/*/MD5_real_O3.ll, the 4 MD5 IR prompts, 4 manifest rows | yes. The only content change is the embedded path line. |
| Round-10 should-fix: function-coverage gap recorded | yes | execution.md "Review round 10 FAIL and fix" | yes (15 / 14 / 13 / 13 functions, md5 present in all views) |

## Blocking
None.

## Should fix
- Claude sampling: the pilot noted in execution.md returned reasoning text only from Haiku 5.5. With temperature 0.2 + reasoning enabled, it is still unconfirmed what OpenRouter actually applies for the Claude models. Before the full run, check a single call per model on the new versions (4.5 / 5) and log the result.
- Notebook VARIANTS/NAME still lack MD5_real_O3 (known follow-up).

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: 8db8a94323e31167758c9e006d5261a7f7ab237b`, `uncommitted_reviewed_files: []`.
- `git diff --name-status -M 5565169..HEAD` -> the embench_iot files are R100. The modified files are only the Makefile, config, tests, the MD5_real bins, its 2 IR files, its 4 IR prompts and manifest.csv. Outside code/: execution.md and the review file only.
- `git diff 5565169..HEAD -- prompts data/ir` -> each changed text file has the single line `../embench_md5/support/beebsc.c` -> `../embench_iot/support/beebsc.c`, plus the 4 MD5 IR manifest rows (new sha256 values, same char counts).
- `grep -liE 'md5|sms4|sm4|lucifer|sbox|_at_' data/asm/stripped/* data/ir/stripped/* prompts/*_stripped__*.txt` -> no files. `strings data/bin/stripped/MD5_real_O3 | grep -iE 'md5|sm4'` -> only `../embench_iot/support/beebsc.c` (no match on the names).
- `git show 10489a3:.../manifest.csv | cmp - <(head -41 manifest.csv)` -> identical. `git diff --quiet 10489a3..HEAD` on the 40 SM4 prompt files -> unchanged.
- Manifest sha256 vs `sha256sum` (CRLF stripped) -> all 48 match.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 28 passed in 0.76s.

# Round 12 — review of 8db8a94..3b8bd23
reviewed_commit: 3b8bd23228f35e6d70c418f5ca807a25bf21e339
VERDICT: PASS
(Header lines 1-2 updated to 3b8bd23 / PASS.)

## Plan coverage (table)
| Change | Implemented | Where | As planned |
|---|---|---|---|
| Gemini_3.5_Flash (google/gemini-3.5-flash) and Gemini_3.1_Pro (google/gemini-3.1-pro-preview): openrouter, family Gemini, runs 1. Header comment says 21 models. | yes | config/sm4_md5.yaml:91-94 | yes. Logged in execution.md. The schema matches run_llm.py (label/provider/model_id/family/rpm/runs; routing is optional). |
| New test test_openrouter_gemini_models_single_run | yes | tests/test_pipeline.py:276-281 | yes |
| project.yaml id_format commits | n/a | project.yaml | no net change 8db8a94..HEAD |

## Blocking
None.

## Should fix
- As for Claude: the OpenRouter Gemini calls send temperature 0.2 + reasoning.enabled. Check that one call per model returns reasoning and that the served model matches (AI Studio answered 3.5 Flash as gemini-3.6-flash).
- The 17 runs prepared under round 11 hold config snapshots without the Gemini entries. That is expected, and the snapshots are unaffected because the earlier entries are unchanged.

## Verified (command -> result)
- `tools.runs.runs code-version` -> `reviewed_commit: 3b8bd23228f35e6d70c418f5ca807a25bf21e339`, `uncommitted_reviewed_files: []`.
- `git diff --stat 8db8a94..HEAD` -> config (+5/-1), tests (+8), execution.md, review file. No other code changed.
- Python: 21 models with unique labels. Exact-label `--models Gemini_3.5_Flash,Gemini_3.1_Pro` filter (the same expression as run_llm.py) -> both selected. Gemini_3.5_Flash_Lite is not matched, because labels are split on commas and compared exactly. There are 8 families, unchanged, so the notebook's 7-colour FAM_COL (Gemma excluded) is still enough.
- `/home/ananyaa/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q` -> 29 passed in 0.77s.
