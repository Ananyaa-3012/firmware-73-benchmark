# Experiment spec — aes-matmul-lookalikes

> **Status: RETROSPECTIVE DRAFT (2026-12-04), not approved.** Recorded after the work was done, from the project's
> code, reports and notes. It describes the experiment as it was run; it was not pre-registered through this spec.

## The fundamental questions
- **What is this experiment?** Do LLMs score AES look-alike programs (AES skeleton kept, operations replaced) by what
  the program computes, or by the AES components they can see in the code?
- **Goal:** (pending — `context/goals.md` has no goals yet; set by project-setup)
- **What do we plan to infer?**
  - Look-alike scored like real AES → the model scores visible AES parts (names, tables, dead code).
  - Look-alike scored low while real AES scores high → the model scores what `main` computes.
- **How will we visualize the results?** Per-model score of each variant next to that model's own AES_real score;
  dynamic avalanche per program (reports/aes-matmul-lookalikes/aes_dynamic).

## Papers this experiment builds on
Not done (literature survey deferred by the researcher, 2026-12-04).

## From the expert panel
No panel was held for this experiment.

## Hypothesis
Models score the AES components they see in the code (names, S-box tables, unused AES functions) rather than what
the program actually computes (researcher's framing, 2026-10-28).

## Programs (variable under test)
Source: `/home/ananyaa/Research/firmware/Firmware_AES_Matmul/source/`.

| Program | Content |
|---|---|
| AES_real | real AES-128 (FIPS-197 after the 2026-10-26 Rcon fix) — each model's reference |
| AES_first(_fixed) | AES skeleton; AddRoundKey = 4×4 matmul (data × key), SubBytes −3, MixColumns +3, data-dependent ShiftRows; no S-box, XOR or key schedule |
| AES_second(_fixed) | runs AES_first's computation; a complete real AES compiled in but never called |
| AES_third(_fixed) | each step checks a global `flag` (never set by the program): 0 = AES_first step, 1 = real AES step |
| AES_fourth | real key schedule (S-box, Rcon) + real ShiftRows; SubBytes 3x+7, MixColumns + / −0x11B, AddRoundKey + |

## Held fixed
Whole-program inputs (IR and assembly, stripped and unstripped); the GenC confusion/diffusion templates with only the
INPUT section changed (`Firmware_73_ClaudeCLI_Sandbox/prompts_aes/`); one prompt per program × variant × layer.

## Baseline
AES_real, per model (a model's own real-AES score is its reference; the dynamic measurement is not).

## Metric
LLM confusion score and diffusion score in [0, 1] (no ground truth: report separation from each model's AES_real,
not accuracy). Dynamic side: plaintext/key avalanche, no-change rate (code/aes-matmul-lookalikes/dynamic/aes_dynamic_measure.py).

## Models and runs
Gemini (AI Studio API, `code/aes-matmul-lookalikes/runs/aes_gemini_run.py`), Claude via the CLI sandbox, OpenRouter models
(reports/aes-matmul-lookalikes/aes_openrouter). Exact model list and run counts: see `execution.md`.

## Known limitations
- AES_first/second/third (original builds) had a macro bug (unbracketed `_Wi_KEY_P_`) that broke ShiftRows; only the
  `_fixed` builds compute the intended design.
- Pre-2026-10-26 AES_real used non-standard round constants; AES_fourth before 2026-10-26 had no linked key schedule.
- Only AES_first is AES-free; second/third/fourth contain real AES code or tables.
- Not pre-registered; retrospective record.
