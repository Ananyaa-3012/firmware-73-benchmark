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
| `SM4_real/Makefile` | builds libsms4 unchanged → `data/bin/{unstripped,stripped}/SM4_real_O3` |
| `SM4_{first,second,third,fourth}/src/*`, `Makefile` | the four look-alikes (design: reports/sm4-md5-lookalikes/architecture.md); targets `unstripped`, `stripped` |
| `pipeline/functions.py` | our function addresses from the unstripped binary (`nm`), minus compiler start-up code |
| `pipeline/extract_asm.py` | Ghidra (pyghidra) disassembly of our functions → `data/asm/<kind>/<PROG>.s`; adds functions Ghidra misses in stripped binaries |
| `pipeline/lift_ir.py` | RetDec v5.0 (benchmark command) → `data/ir/<kind>/<PROG>.ll`; removes start-up functions and `!insn.addr` metadata; neutral names for RetDec crypto labels in stripped IR |
| `pipeline/build_prompts.py` | fills `prompts/templates/*` with the whole program → 40 prompts + `prompts/manifest.csv` (sha256) |
| `pipeline/build_extract.sh` | runs build → exit-code checks → asm → IR → prompts → prompt checks |
| `pipeline/run_llm.py` | sends prompts to models (OpenRouter / AI Studio), retries (AI Studio overloads: until ok), pacing, per-model runs, one JSON per call, Langfuse traces; output to `$RP_RUN_DIR` |
| `pipeline/run_tmux.sh` | starts one tmux session per model, 2 s apart |

## Config keys used
`variants, programs, data_dir, templates_dir, prompts_dir, runs_dir, ghidra_install_dir, retdec_bin, views,
layers, placeholders.program, env_file, runs, temperature, top_p, reasoning, max_output_tokens, retry,
request_timeout_s, default_rpm, providers, models`.

## Outputs
Inputs to the LLM (`data/bin`, `data/asm`, `data/ir`, `prompts/`) are committed with the code, so a run is tied to
exact inputs. LLM outputs go to the framework run folder (`experiments/sm4-md5-lookalikes/runs/<run-id>/`) via
`RP_RUN_DIR`: `calls/…json`, `logs/run_llm_<model>.log`, `metrics/summary_<model>.json` (counts + list of failed / timed-out / truncated calls).

## Verification (done 2026-12-04, before commit)
- Build: exit codes real 0, first/second/third 255, third with flag 1 → 0, fourth 255.
- asm: stripped = unstripped (functions, instructions, rotations) for all 5; SM4_second has its 3 dead functions;
  rotation counts match the source (first 128 = 32 × 4).
- IR: 0 `insn.addr`; only our functions; 0 `SMS4`/`Lucifer`/`sbox` in stripped IR.
- Prompts: 40, no placeholder left, sha256 in manifest; largest ≈ 61k tokens.
- `run_llm.py --dry-run`: 2,400 calls (5 runs for 11 models, 1 run for Kimi/GPT); one test call per model returned "OK" (2026-12-04,
  Gemma 4 31B: 503 overload at the time).

## Run commands (after approvals)
One `runs prepare` per model, command `code/sm4-md5-lookalikes/pipeline/run_llm.py --models <label>` with the
firmware env's python; the researcher starts the 16 prepared `run.sh` (one tmux session each, 2 s apart).

## Review focus
- `functions.py` keeps every function from our sources (incl. dead / uncalled) and only drops start-up code.
- `clean_ir` never drops our functions or globals; neutral renaming only in stripped IR.
- `run_llm.py`: resume never re-sends ok calls; prompt sha256 check; keys never logged; reasoning settings as in config.
