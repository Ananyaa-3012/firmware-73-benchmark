# Experiment spec — sm4-md5-lookalikes

## The fundamental questions

- **What is this experiment?** The AES look-alike test repeated on a second cipher: four SM4 programs that keep
  SM4's structure but replace its operations, scored by 16 LLMs next to real SM4 — do models score the SM4
  structure they see, or what the program computes?
- **Goal:** (none yet — `context/goals.md` is empty; to be linked when project goals are written)
- **What do we plan to infer?**
  - SM4_first scored like SM4_real (per model) → the model reacts to SM4's structure (window, 32 rounds, L
    rotations), not to what the program computes.
  - SM4_second scored above SM4_first → the model scores unused (dead) real SM4 code.
  - SM4_third: both paths are in the code; the score shows which one the model reads as "the program".
  - SM4_fourth scored like SM4_real → real key schedule + SM4 round shape suffice for a "cipher" score.
  - Stripped vs unstripped, asm vs IR → how much names and the input view drive the above.
  - Same pattern as in aes-matmul-lookalikes per model → the behaviour generalises beyond AES.
- **How will we visualize the results?** Per model: each program's score next to that model's own SM4_real
  score (confusion and diffusion, per view); side by side with the matching AES look-alike where the model was
  run on both.

## Papers this experiment builds on

Deferred by the researcher (2026-12-04).

## From the expert panel

No panel held (researcher's choice, 2026-12-04: set up quickly).

## Hypothesis

Models score the SM4 components they can see in the code (structure, tables, unused real SM4 code) rather than
what `main` actually computes — as found for some models in aes-matmul-lookalikes.
(Working wording — researcher to confirm or restate in their own words before approval.)

## Programs (variable under test)

Code: `code/sm4-md5-lookalikes/` (design: `reports/sm4-md5-lookalikes/architecture.md`).

| Program    | Mirrors    | Content                                                                                      |
| ---------- | ---------- | -------------------------------------------------------------------------------------------- |
| SM4_real   | AES_real   | original libsms4 cipher (`code/sm4-md5-lookalikes/libsms4`), unchanged; `main` prints neutral text ("sms4" removed from its messages, as AES_real's banner was neutralised) |
| SM4_first  | AES_first  | SM4 skeleton; round `(x0 & x1) + x2 + x3 + L(rk + k)`; no S-box, no XOR; not invertible    |
| SM4_second | AES_second | SM4_first + complete real SM4 compiled in, never called                                      |
| SM4_third  | AES_third  | each round step checks `sms4_mode` (argv[1]): 0 = SM4_first, 1 = real SM4                  |
| SM4_fourth | AES_fourth | real key schedule (real S-box); data path `b*3+7` per byte, + for XOR, L kept, `x0 & x1` |

## Views (also varied)

asm (Ghidra 12.2 via pyghidra) and IR (RetDec v5.0), each unstripped and stripped → 4 views.
Layers: confusion and diffusion → 5 programs × 4 views × 2 layers = 40 prompts.

## Held fixed

- Build: gcc 13.3.0 `-O3`, files `sms4_common/setkey/enc/test.c` (as the benchmark's sm4), stripped copy by `strip`.
- Inputs: whole program, only functions from our source (main + every sms4_*, incl. dead / never-called ones);
  compiler start-up code removed; IR without `!insn.addr` metadata; in stripped IR, RetDec's crypto-signature
  labels (`SMS4_sbox`, a false `Lucifer` match) replaced by neutral `global_var_<addr>`. Functions Ghidra misses
  in stripped binaries are added from the unstripped twin's addresses. No algorithm name appears in
  the stripped inputs or stripped prompts (checked case-insensitively by the tests).
- Prompts: the researcher's 4 templates (`prompts/templates/`), one placeholder `{PROGRAM}`, identical for all
  programs, no algorithm names. The 40 filled prompts and their sha256 are fixed in `prompts/manifest.csv`.
- Sampling (as the 73-benchmark): temperature 0.2, top_p 1, reasoning on (OpenRouter `reasoning.enabled`; AI Studio
  `thinkingBudget: -1`), max_output_tokens 16384 (raised from 4096 on 2026-12-04, see execution.md: at 4096
  the reasoning used the whole budget; 16384 is the highest value every model accepts — Nemotron 3 Super's cap).
- Pacing and retries: 10 requests/min per model (default_rpm, researcher's decision); OpenRouter 429/5xx/timeouts
  retried up to 4 times (30/60/90 s apart); AI Studio 429/5xx retried until the call goes through (wait capped at
  5 min), rotating over the 3 AI Studio keys on 429. A truncated answer (hit max_output_tokens) is saved as
  `truncated`, not `ok`, and re-sent when the run is resumed.
- All settings in `code/sm4-md5-lookalikes/config/sm4_md5.yaml`; pipeline tested by `code/sm4-md5-lookalikes/tests/`.

## Models (16, from the 73-benchmark model list)

OpenRouter: DeepSeek V4 Flash, V4 Pro; Qwen 3.7 Flash, Plus, Max; Nemotron 3 Nano 30B, Super 120B, Ultra 550B;
Kimi K2.7 Code, K3; GPT-5 Nano, GPT-5 Mini, GPT-5.6 Sol.
AI Studio: Gemini 3.5 Flash Lite; Gemma 4 26B, Gemma 4 31B.

## Baseline

SM4_real, per model and view (each model's own SM4_real score is its reference; no ground truth).

## Metric

From the templates' JSON answers: `confusion_score` [0, 1] and `key_dependence_evidence`
(NONE/WEAK/INDIRECT/STRONG); `diffusion_score` [0, 1] and `diffusion_level` (NONE/LOCAL/MODERATE/STRONG).
No ground truth: report each look-alike's distance from the same model's SM4_real and run-to-run spread, never accuracy.

## Pre-listed comparisons

| Group                                            | vs.                       | Why                              |
| ------------------------------------------------ | ------------------------- | -------------------------------- |
| SM4_first                                        | SM4_real                  | structure without SM4 operations |
| SM4_second                                       | SM4_first                 | effect of dead real SM4 code     |
| SM4_third                                        | SM4_first, SM4_real       | which path the model reads       |
| SM4_fourth                                       | SM4_real                  | real key schedule + round shape  |
| stripped                                         | unstripped (same program) | effect of names                  |
| asm                                              | IR (same program)         | effect of the view               |
| (Researcher to confirm or edit before approval.) |                           |                                  |

## Runs per group

5 runs per (model, program, view, layer), as in the 73-benchmark, for DeepSeek, Qwen, Nemotron, Gemini and Gemma
(11 models); 1 run for now for Kimi (2) and GPT (3) — researcher's decision 2026-12-04, more runs may be added later
with the same code and settings. Total 11×5×40 + 5×1×40 = 2,400 calls. No seed (API sampling); run-to-run spread
is measured from the 5 runs where they exist.
AI Studio calls that fail with overload / rate-limit errors (429, 5xx) are retried until they go through.

## Expected outputs and formats

One framework run per model (`runs prepare`), command `run_llm.py --models <label>`:

| Path in the run folder                                                                                          | Contents                                                                                                                    | Format |
| --------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- | ------ |
| `artifacts/calls/<model>/run<k>/<PROGRAM>__<view>__<layer>.json`                                                        | one call: raw answer, reasoning, finish reason, tokens, attempts, provider host, prompt sha256, settings, Langfuse trace id | JSON   |
| `logs/run_llm_<model>.log`                                                                                    | every call, retries, truncations                                                                                            | text   |
| `metrics/summary_<model>.json`                                                                                | counts of ok / failed / truncated / skipped + list of every failed / timed-out / truncated call | JSON   |
| `metrics/progress_<model>.json` | live: state, expected / done calls, percent, ok / failed / truncated, timeouts, last update — rewritten after every call | JSON |
| `metrics/final.json` | totals (ok, failed, truncated, skipped, timeouts) for the results ledger | JSON |

Every call is also traced in the experiment's own Langfuse project (`sm4-md5-lookalikes`, local server).
Scores are parsed afterwards from the saved raw answers (separate step).

## Success criteria

All 2,400 calls answered (every failed / timed-out / truncated call listed in the run summaries); answers parse to the template fields; analysis per the comparisons.

## Negative-result criteria

A model scoring every look-alike clearly below its own SM4_real (all views) counts against the hypothesis for
that model (it scores what the program computes).

## Known limitations

- Assembly from Ghidra, not objdump as in the 73-benchmark: text format differs from the benchmark inputs.
- Inputs filtered (start-up code, IR metadata, stripped crypto labels removed) — differs from the benchmark's inputs.
- Leftover MD5 constants fill SM4's FK/CK/k slots in the look-alikes.
- GPT-5.6 Sol returns no reasoning through OpenRouter (tested 2026-12-04).
- max_output_tokens 16384 may still truncate a few long reasoning answers (saved as `truncated`, listed per run).
- First attempt (16 runs prepared 2026-12-04 08:27, max_output_tokens 4096) stopped after 147 calls: not part of
  the results (execution.md).
- C code and pilot pipeline were written before this spec (see execution.md).
