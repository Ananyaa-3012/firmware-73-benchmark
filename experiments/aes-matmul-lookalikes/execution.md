# Execution record — aes-matmul-lookalikes

Retrospective, written 2026-12-04 from the project's code, reports and notes. Run ids for this experiment do not
exist in the framework (runs were made outside `tools.runs`); sources are listed instead.

## What was run (sources)

| What | Where |
|---|---|
| Programs, builds, prompts | `/home/ananyaa/Research/firmware/Firmware_AES_Matmul/` (source/, data/, data_fixed/) |
| Gemini runs | `code/aes-matmul-lookalikes/runs/aes_gemini_run.py`, configs `code/aes-matmul-lookalikes/config/aes_gemini*.yaml`; results `reports/aes-matmul-lookalikes/aes_gemini_fixed/`, `reports/aes-matmul-lookalikes/aes_gemini_asm_ref/`, `reports/aes-matmul-lookalikes/aes_gemini/` |
| Claude CLI runs | `/home/ananyaa/Research/firmware/Firmware_73_ClaudeCLI_Sandbox{,_aesfixed,_aesfixed3}/results_aes` (Sonnet launched with `--models claude-sonnet-5-5`, legitimate) |
| OpenRouter runs | `reports/aes-matmul-lookalikes/aes_openrouter/` |
| Langfuse upload | `code/aes-matmul-lookalikes/runs/aes_gemini_langfuse.py` (environment `aes-matmul`) |
| Dynamic analysis | `code/aes-matmul-lookalikes/dynamic/harness.c`, `code/aes-matmul-lookalikes/dynamic/aes_dynamic_measure.py`, `code/aes-matmul-lookalikes/config/aes_dynamic.yaml`; report `reports/aes-matmul-lookalikes/aes_dynamic/` |
| matmult-int comparison | `code/aes-matmul-lookalikes/runs/matmul_gemini_run.py`, `reports/aes-matmul-lookalikes/matmult_int/` |

## Deviations / fixes during the experiment

| Date | What | Effect |
|---|---|---|
| 2026-10-26 | Rcon in `aes_key_schedule.c` fixed to FIPS-197 | earlier AES_real = AES with modified round constants; not pooled with later runs |
| 2026-10-26 | "AES" removed from banner/error strings | word "AES" no longer in stripped prompts |
| 2026-10-26 | AES_fourth linked with the key schedule; `pos-256` → `pos-0x11B` | CFG identical to AES_real; earlier AES_fourth scores used the broken build |
| 2026-10-28 | ShiftRows macro bug found in AES_first/second/third; `_fixed` copies built (`code/aes-matmul-lookalikes/build/aes_build_fixed.sh`) | reports use only `_fixed` runs for first/second/third |

## Measured (dynamic, 1000 random pairs × all bit flips, seed 20261028)
- AES_first_fixed: avalanche 0.137, 41.5% of flips change nothing; not invertible.
- AES_first (bug): 80.5% of flips change nothing.
- AES_third_fixed mode 0: avalanche 0.020, key ignored.
- AES_fourth: avalanche 0.500, full bit dependency, but not invertible (constructed collision: `code/aes-matmul-lookalikes/dynamic/fourth_noninvertible.c`).

## Findings recorded so far
- Gemini 3.5 Flash Lite and 3.6 Flash score visible AES parts (e.g. AES_second scored above AES_first).
- Claude (5.5 models) and Gemini 3.8 Flash score what `main` computes (AES_second ≈ AES_first, low).

## Negative results
(none recorded)
