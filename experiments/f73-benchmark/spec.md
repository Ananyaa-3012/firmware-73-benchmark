# Experiment spec — f73-benchmark

> **Status: RETROSPECTIVE DRAFT (2026-12-04), not approved.** The project's main study, recorded after the runs from
> `context/primary_question.md`, `context/decision_log.md` and the project's code and reports.

## The fundamental questions
- **What is this experiment?** LLMs score structural confusion and diffusion of 73 algorithms (32 block ciphers,
  41 others) from LLVM IR / assembly; do the scores separate block ciphers from the rest, and how stable are they?
- **Goal:** (pending — `context/goals.md` has no goals yet)
- **What do we plan to infer?** (from primary_question.md)
  - Separation of block vs non-block scores per model → which models can tell them apart (no ground truth threshold).
  - Agreement across 5 repeated runs → which models / algorithms are unstable, and whether 5-run agreement reduces
    false positives compared with one run.
  - CLI (agentic) vs OpenRouter (API) runs → whether the agentic path adds noise (pre-registered 2026-10-24).
- **How will we visualize the results?** The 73-benchmark textbook report (Overleaf) and the pitch deck.

## Papers this experiment builds on
Deferred (literature survey not done).

## Hypothesis
See `context/primary_question.md` (current statement and sub-questions, researcher's words).

## Programs and variants
73 algorithms × 6 input variants (unstripped/stripped IR, unstripped/stripped asm, combined unstripped/stripped);
binaries `~/Research/firmware/Dataset/binaries_*` (gcc, `-O3`), asm by objdump, IR by RetDec v5.0.

## Models and runs
23 models (8 families); single runs and 5-run repeats; coverage uneven outside the 3-model unstripped-IR set.
Runs and database live in `~/Research/firmware/firmware-73-benchmark` (DB `/scratch/ananyaa/db/firmware-73-benchmark/f73.db`).

## Metric
Confusion and diffusion scores in [0, 1]; no ground truth (report separation and consistency, never accuracy).

## Pre-registered side comparison
CLI vs OpenRouter (Haiku 4.5): `context/decision_log.md`, entries of 2026-10-24.

## Known limitations
- Input errors in the benchmark (zlib = SHA-256 source, RC2/5/6 share a genB input, stitched runs): see
  `reports/f73-benchmark/model_behaviour/experimental_errors.md`.
- Runs were made outside the framework (no run ids); retrospective record.
