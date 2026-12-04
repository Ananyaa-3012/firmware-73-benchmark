# Execution record — sm4-md5-lookalikes

## Planned vs. executed

| Planned run | Executed? | Run id | Skip reason |
|---|---|---|---|
| (none yet) | | | |

## Deviations from the spec

| Date | What | Who decided |
|---|---|---|
| 2026-12-03/04 | C code for SM4_first..fourth written (3 drafts) before this spec and before a code plan | researcher, with Claude |
| 2026-12-04 | Design decisions taken in conversation, before the spec: XOR → +; keep 32 rounds and window; no MD5 F functions or feed-forward (must read as SM4, not MD5); SM4's L applied to key material only in SM4_first; non-invertible via `x0 & x1`; SM4_third flag per step from the command line; SM4_fourth keeps the S-box only in the key schedule; one self-contained folder per variant; gcc -O3 like the benchmark sm4 | researcher |
| 2026-12-04 | Tools: Ghidra 12.2 + pyghidra 3.2.0 (conda env `ghidra`); RetDec v5.0 installed at `~/opt/retdec` (reproduces the benchmark's sm4 IR byte for byte) | researcher |
| 2026-12-04 | Pipeline scripts to be written by the researcher, from scratch; Langfuse: new dedicated project | researcher |

## Negative results
(none yet)

## Implementation review round 1 (2026-12-04)
Review of commit 5a16c7b: FAIL (no tests; SM4_real's printed "sms4" text in stripped IR; should-fixes). Fixed:
SM4_real's test driver copy with neutral text (libsms4 unchanged); 21 tests; truncated answers re-sent; key
rotation over the 3 AI Studio keys; settings moved to the config; RunContext for framework runs. Researcher:
rpm stays at the default 10/min; Kimi and GPT 1 run each for now; AI Studio overloads retried until they go through.

## First attempt stopped (2026-12-04, max_output_tokens 4096)
16 runs prepared at 08:27 (run ids 20261204-082742 … 20261204-082743-10), started 08:29, stopped by the researcher
~08:40 after 147 calls (118 ok, 18 failed, 11 truncated). Every failed / truncated call had finish_reason "length"
at exactly 4096 output tokens: the reasoning used the whole budget (failed = no answer at all, truncated = answer
cut off). These runs are NOT part of the results. Decision (researcher): max_output_tokens 16384 (the highest value
all 16 models accept), new runs prepared. Also: live progress file per run, tmux sessions named by model, run folders
without checkpoints/ and figures/.
