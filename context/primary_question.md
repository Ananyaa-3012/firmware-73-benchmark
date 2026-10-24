# Primary Question

_(set by project-setup — do not fill in manually, run the skill)_

## Current statement

Do LLM confusion/diffusion scores on LLVM IR separate block ciphers from non-block
ciphers, and does requiring agreement across 5 repeated runs reduce false positives
compared with a single run?

### Sub-questions (researcher's words, 2026-10-24)

1. Stability — "By doing the 5 run analysis, we're trying to understand what are the
   ciphers and what are the models that are most unstable when it comes to this
   scoring process."
2. Overall claim — "we're essentially trying to put a claim on the models' performance
   as a whole" (all 23 models).
3. Agentic vs API runs — a smoke test of 10 algorithms on Haiku 4.5 and 5.5 run
   through the agentic system (no API key) is compared with the existing Haiku API
   runs: "Is it introducing much of noise, or is it relatively similar?"

### The idea (A1, from the original repo's CLAUDE.md, confirmed by the researcher)

Whether LLMs can detect block ciphers from LLVM IR by scoring structural confusion
(non-linearity) and diffusion (bit-spreading), across 73 firmware algorithms
(32 block ciphers + 41 non-block ciphers).

### Known constraints

- No set block / non-block threshold: "this scoring is not deterministic."
- Data: 6 variants × 73 algorithms × 23 models (8 families), single runs and 5-run
  repeats; coverage is uneven outside the 3-model unstripped-IR set.

### Why it matters (A3)

(open — not yet answered)

## Changelog

- 2026-10-24 — first statement, project-setup (researcher's wording).
