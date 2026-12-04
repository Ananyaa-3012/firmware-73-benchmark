# Code plan — sm4-md5-lookalikes

> Written 2026-12-04 AFTER the code: the C variants and the pipeline were built with the researcher during design
> (see experiments/sm4-md5-lookalikes/execution.md). This plan states what the code is and how it is verified;
> the implementation review checks the committed code against it.

## Scope
Everything under `code/sm4-md5-lookalikes/`. Settings only in `config/sm4_md5.yaml`; keys only in `.env`
(git-ignored).

## Files and what each does

| File | Role |
|---|---|
| `libsms4/` | original SM4 source, unchanged |
| `SM4_real/Makefile`, `SM4_real/src/sms4_test.c` | builds libsms4's cipher files unchanged + a copy of its test driver with "sms4" removed from the printed messages (as AES_real's banner was neutralised) → `data/bin/{unstripped,stripped}/SM4_real_O3` |
| `SM4_{first,second,third,fourth}/src/*`, `Makefile` | the four look-alikes (design: reports/sm4-md5-lookalikes/architecture.md); targets `unstripped`, `stripped` |
| `pipeline/functions.py` | our function addresses from the unstripped binary (`nm`), minus compiler start-up code |
| `pipeline/extract_asm.py` | Ghidra (pyghidra) disassembly of our functions → `data/asm/<kind>/<PROG>.s`; adds functions Ghidra misses in stripped binaries |
| `pipeline/lift_ir.py` | RetDec v5.0 (benchmark command) → `data/ir/<kind>/<PROG>.ll`; removes start-up functions and `!insn.addr` metadata; neutral names for RetDec crypto labels in stripped IR |
| `pipeline/build_prompts.py` | fills `prompts/templates/*` with the whole program → 40 prompts + `prompts/manifest.csv` (sha256) |
| `pipeline/build_extract.sh` | runs build → exit-code checks → asm → IR → prompts → prompt checks |
| `pipeline/run_llm.py` | sends prompts to models (OpenRouter / AI Studio): pacing (rpm), retries (AI Studio 429/5xx: until ok), rotation over the 3 AI Studio keys on 429, per-model runs, one JSON per call (truncated answers saved as `truncated` and re-sent on resume), Langfuse traces; framework runs use `RunContext` (config snapshot, run-folder subdirs, `metrics/final.json`) |
| `pipeline/run_context.py` | copy of the project's `code/run_context.py`, so the experiment folder is self-contained |
| `pipeline/run_tmux.sh` | one tmux session per model (named `sm4md5_<model>`), `tmux_stagger_s` apart: `runs <run.sh>…` (counted) or `pilot [labels]` |
| `pipeline/progress.py` | read-only progress table of the runs (see Outputs) |
| `tests/test_pipeline.py` | 21 tests, no API calls: `our_functions`, `clean_ir` (start-up/metadata removal, neutral names only in stripped), committed IR/prompt cleanliness, resume skip / re-send, truncation status, sha256 refusal, AI Studio key rotation, retry limit |

## Config keys used
`variants, programs, data_dir, templates_dir, prompts_dir, runs_dir, ghidra_install_dir, retdec_bin,
retdec_timeout_s, python_ghidra, python_llm, tmux_stagger_s, views, layers, placeholders.program, env_file, runs,
temperature, top_p, max_output_tokens, retry, request_timeout_s, default_rpm (10/min, researcher 2026-12-04),
providers (api_base, key_vars, reasoning / thinking, retry_until_ok, max_wait_s), models (label, provider,
model_id, family, rpm, runs), langfuse (session_format, trace_name_format)`. Compiler and flags live in the
Makefiles (gcc -O3).

## Outputs
Inputs to the LLM (`data/bin`, `data/asm`, `data/ir`, `prompts/`) are committed with the code, so a run is tied to
exact inputs. LLM outputs go to the framework run folder (`experiments/sm4-md5-lookalikes/runs/<run-id>/`) through `RunContext`:
`artifacts/calls/<model>/run<k>/…json`, `logs/run_llm_<model>.log`, `metrics/summary_<model>.json` (counts + list of
failed / timed-out / truncated calls), `metrics/progress_<model>.json` (live, rewritten after every call),
`metrics/final.json` (ok, failed, truncated, skipped, timeouts → ledger). Run folders have only logs/, metrics/,
artifacts/, env/ (project.yaml `runs.subdirs`). `pipeline/progress.py` (read-only) shows every model's latest run:
calls done / expected, ok / failed / truncated, retries, key switches, last call, running / stopped / done, ETA.

## Verification (done 2026-12-04, before commit)
- Build: exit codes real 0, first/second/third 255, third with flag 1 → 0, fourth 255.
- asm: stripped = unstripped (functions, instructions, rotations) for all 5; SM4_second has its 3 dead functions;
  rotation counts match the source (first 128 = 32 × 4).
- IR: 0 `insn.addr`; only our functions; 0 `sms4`/`sm4`/`lucifer`/`sbox` (case-insensitive) in stripped IR and stripped prompts.
- Tests: `python -m pytest code/sm4-md5-lookalikes/tests -q` → 23 passed.
- Round 3 (2026-12-04): max_output_tokens 4096 → 16384 after the first attempt's reasoning used the whole budget.
- Prompts: 40, no placeholder left, sha256 in manifest; largest ≈ 61k tokens.
- `run_llm.py --dry-run`: 2,400 calls (5 runs for 11 models, 1 run for Kimi/GPT); one test call per model returned "OK" (2026-12-04,
  Gemma 4 31B: 503 overload at the time).

## Run commands (after approvals)
One `runs prepare` per model (`--config code/sm4-md5-lookalikes/config/sm4_md5.yaml`, command
`<python_llm> code/sm4-md5-lookalikes/pipeline/run_llm.py --models <label>`); the researcher starts the 16 prepared
`run.sh` with `run_tmux.sh runs …`.

## Review focus
- `functions.py` keeps every function from our sources (incl. dead / uncalled) and only drops start-up code.
- `clean_ir` never drops our functions or globals; neutral renaming only in stripped IR.
- `run_llm.py`: resume never re-sends ok calls; prompt sha256 check; keys never logged (only key-variable names); reasoning settings as in config; RunContext use.
- Review of commit 5a16c7b (FAIL): every blocking and should-fix item addressed (tests; SM4_real text; truncation; `--models=`; key rotation; config-only settings; unused keys removed; RunContext; run_tmux modes; usage line).
