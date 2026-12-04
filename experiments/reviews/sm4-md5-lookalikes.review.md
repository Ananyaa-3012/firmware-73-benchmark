reviewed_commit: 5a16c7b87d700c071d16dd471bed2f2b05c0daae
VERDICT: FAIL

Scope: `code/sm4-md5-lookalikes/` at 5a16c7b; plan `code/plans/sm4-md5-lookalikes.md` (approved, sha256 3671b319… matches state.json),
spec `experiments/sm4-md5-lookalikes/spec.md` (approved, sha256 c2743ac7… matches). `uncommitted_reviewed_files`: none.
There is no `code/plans/sm4-md5-lookalikes.progress.md`, so there is no base commit and no `Ruling:` log. The plan was written after the code, so the whole folder was reviewed as new.
`check-approval --gate spec:/code-plan:sm4-md5-lookalikes` printed "gate ... is not in config gates.registry" (a tool or config problem; the registry in pipeline.yaml does list them). Approval was confirmed instead by comparing sha256 against `context/state.json`.

## Plan coverage

| Plan item | Implemented | Where | As planned |
|---|---|---|---|
| libsms4 unchanged; SM4_real builds it | yes | SM4_real/Makefile (S=../libsms4/src) | yes |
| 4 look-alikes + Makefiles (unstripped/stripped) | yes | SM4_{first..fourth}/Makefile, src/ | yes (`make -n` nothing to do: committed bins up to date) |
| functions.py: nm, drop start-up only | yes | pipeline/functions.py:7-19 | yes (T/t minus 7 start-up names; nm lists only main + sms4_* besides those) |
| extract_asm.py: Ghidra, add missed functions | yes | pipeline/extract_asm.py (add_missing_functions, disassemble) | yes |
| lift_ir.py: RetDec, drop start-up and insn.addr, neutral labels in stripped | yes | pipeline/lift_ir.py:31-61 | yes, but see Blocking 2 |
| build_prompts.py: 40 prompts + manifest sha256 | yes | pipeline/build_prompts.py | yes |
| build_extract.sh | yes | pipeline/build_extract.sh | yes (header names wrong file, see Should fix) |
| run_llm.py: providers, retries, until-ok AI Studio, pacing, per-model runs, JSON per call, Langfuse, RP_RUN_DIR | yes | pipeline/run_llm.py | yes |
| run_tmux.sh | yes | pipeline/run_tmux.sh | uses the pilot path, not the prepared run.sh (see Should fix) |
| Config keys listed | yes | config/sm4_md5.yaml | `reasoning`, `variants`, `compiler`, `cflags`, `langfuse.*` are declared but never read (see Should fix) |

Spec "Held fixed" settings: temperature 0.2, top_p 1, max_output_tokens 4096 are read from config (run_llm.py:68-70, 92-93). Reasoning is on through `providers.openrouter.reasoning {enabled: true}` and `providers.aistudio.thinking {thinkingBudget: -1}`. There are 16 models. Runs are 5, and 1 for the 2 Kimi and 3 GPT models. AI Studio retries until ok on 429/500/503/504 (run_llm.py:131-145). All of these match the spec.

## Blocking

1. **No tests at all.** `find` found no `tests/` directory and no `test_*.py` anywhere in the project. Results depend on `clean_ir` (lift_ir.py:31), `our_functions` (functions.py:11), resume (run_llm.py:208-209) and the sha256 refusal (run_llm.py:211-212). None of these has a test. `code/tests/` with at least these four is required (checklist item 4).
2. **SM4_real's stripped IR names the algorithm.** `data/ir/stripped/SM4_real_O3.ll:9` (and the next lines) keeps libsms4's printf strings, `c"sms4 key scheduling not passed!"`, "sms4 encrypt pass!" and others. They go into `prompts/SM4_real_O3__ir_stripped__{confusion,diffusion}.txt`, for example lines 51-55 and 31-35. The look-alikes have no strings by design (architecture.md:21), and the stripped asm view does not include the strings. So the baseline's stripped-IR view alone tells the model "sms4", which confounds the per-view comparison against SM4_real. The plan's check "0 `SMS4`/`Lucifer`/`sbox` in stripped IR" passes only because grep is case-sensitive. The researcher must rule on this:
   - keep it (and say so in the spec or execution, since the benchmark's sm4 had the same strings), or
   - neutralise the strings the way AES_real's banner was neutralised.
   Either ruling must then be recorded.

## Should fix

- run_llm.py:213: a call that hits `finish=length/MAX_TOKENS` is saved with `status: "ok"`, so resume never re-sends it. Only the summary marks it truncated. If this is intended, state it.
- run_llm.py:42: `TAG` is parsed from raw `sys.argv`, so `--models=X` (with `=`) gives the tag "all" and parallel processes share one log and summary file.
- run_llm.py:30-34 and run_llm.py:120: 14 of 16 models have `rpm: null`, so they fall back to `default_rpm: 10`. The config comment (sm4_md5.yaml:47) says "fill in before running". Confirm the rates first. The Gemma model IDs are also marked unconfirmed (sm4_md5.yaml:73-74).
- run_llm.py:89-90 and sm4_md5.yaml:43: AI Studio lists three keys but only `key_vars[0]` is ever used. 502 is retried, but only up to max_attempts, because it is not in `retry_until_ok`.
- Config keys that are declared but not used:
  - `reasoning: true` (sm4_md5.yaml:32): the real switches are under providers.
  - `variants`, `compiler`, `cflags`: the Makefiles hard-code `gcc -O3`, and build_extract.sh:10 repeats the variant list.
  - `langfuse.session_format` and `trace_name_format`: run_llm.py:174 builds the session and trace names inline.
- Hard-coded values outside the config (CODING_STANDARDS §1):
  - lift_ir.py:22: `TIMEOUT_S = 1800`
  - build_extract.sh:9 and run_tmux.sh:15: the `$HOME/miniconda3/...` interpreter paths
  - run_tmux.sh:16: `STAGGER_S=2`
  - extract_asm.py and lift_ir.py: `KINDS` (KINDS is fixed by design, so this one is minor)
- Output routing: writing directly under `$RP_RUN_DIR` (run_llm.py:40) does put every file in the framework run folder, so the routing is acceptable. But it bypasses `run_context.py`, with three consequences:
  - the config is read from `code/.../config/sm4_md5.yaml` (run_llm.py:21), not from the run's config snapshot, and `runs rerun --set/--vary` overrides will be ignored;
  - `calls/` and `logs/` are not checked against the manifest's `subdirs`;
  - nothing is written to the manifest's `metrics_final` file, so the ledger gets no row (only `metrics/summary_<TAG>.json`).
  At minimum, write the counts through `RunContext.save_final_metrics` and read the config from `ctx.config()`, or record a ruling that this script is exempt.
- run_tmux.sh: the comment at line 4 says the output goes to `runs/pilot`, and the script calls run_llm.py directly. That is fine for pilots, but the plan's counted runs must go through the 16 prepared `run.sh`. Label it as pilot-only.
- build_extract.sh:4: the usage line says `build_and_extract.sh`, but the file is `build_extract.sh`.
- functions.py: the `W data_start` symbols are correctly excluded (they are not T/t). No issue, noted only for the record.

## Verified (command → result)

- `sha256sum` of plan and spec against `context/state.json` → both match the approved hashes.
- `tools.runs.runs code-version` → reviewed_commit_line as above; `uncommitted_reviewed_files: []`.
- `python -m py_compile pipeline/*.py` (firmware env) → compiled, no errors.
- `RP_RUN_DIR=<scratch> run_llm.py --dry-run` → "16 models, runs [1, 5] x 40 prompts = 2400 calls" (11×5×40 + 5×1×40). `--models Kimi_K3` gave 40 calls; `--models Gemma4_31B` gave 200 calls.
- Manifest sha256 recomputed for all 40 prompts → 40/40 match. `grep -l "{PROGRAM}"` → 0 files.
- `nm --defined-only` on the 5 unstripped binaries → T/t symbols are only main, sms4_*, and the 7 STARTUP names. SM4_second has 8 functions (including expand_key_rev and encrypt_block). The `^define` count in stripped and unstripped IR is equal for every program: 5/5/8/5/5. All stripped defines are `function_<nm addr>`.
- `grep -c insn.addr data/ir/*/*.ll` → 0 in every file. `grep -i sms4|lucifer|sbox` in stripped IR and asm → only the SM4_real IR string literals (Blocking 2).
- `make -n -C SM4_first unstripped` → "Nothing to be done": the committed binaries are current.
- `git check-ignore` → `.env` is ignored (`.gitignore:4`); `runs/*` is ignored (`.gitignore:16`).
- Keys: they are sent only in headers (run_llm.py:75, 90). The URL holds no key, so `str(RequestException)` cannot leak it. `load_env` never prints values. No log line formats `os.environ`.
- Resume and sha: run_llm.py:208-209 skips only `status == "ok"`. run_llm.py:211-212 exits when the sha256 does not match. Writes are atomic (tmp + replace).
- Symbolic verification: not applicable (no numeric formulas; the pipeline transforms text and sends calls).
- Not run: no LLM call, no run_tmux.sh, no run.sh, no rebuild or extraction.
