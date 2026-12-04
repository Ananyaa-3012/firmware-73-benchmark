# STATUS

## Primary question
Do LLM confusion/diffusion scores on LLVM IR separate block ciphers from non-block ciphers, and does 5-run agreement
reduce false positives? (full: primary_question.md)

## Where we are
- Framework stages: none marked complete (`where` still suggests project-setup; no goals in goals.md).
- Repo organised by experiment (2026-12-04): code/<exp>, reports/<exp>, experiments/<exp>.
- Experiments recorded (2026-12-04):
  - `f73-benchmark` — main study (textbook report, model behaviour, pitch deck); retrospective record.
  - `aes-matmul-lookalikes` — finished study, retrospective spec + execution record (not approved).
  - `sm4-md5-lookalikes` — NEW, draft spec. C code for 4 variants in `code/sm4-md5-lookalikes/` (draft 3, syntax-checked,
    not built). Docs: `reports/sm4-md5-lookalikes/architecture.md`, `reports/sm4-md5-lookalikes/pipeline_guide.md`.
- Last session: 2026-12-03/04, SM4–MD5 design with the researcher (decisions in decision_log.md).

## Open threads
- sm4-md5: researcher builds the 4 variants + SM4_real, writes pyghidra / RetDec / prompt / LLM scripts (from
  scratch, Langfuse in a new project); ≥3 review iterations of the C code before freezing.
- sm4-md5 spec still open: models, runs per cell, template fields, comparisons, success/negative criteria, goal id.
  Then code-plan → implementation review → `runs prepare` before counted runs.
- Avalanche harness for SM4 variants (not written; compare with AES_first_fixed 0.137).
- Literature survey for both experiments deferred by the researcher.
- Goals not written (both specs have no Goal line).

## Runs waiting for you / in progress
None in the framework.

## Next decision needed from the user
- Finish the sm4-md5 spec fields above, then approve it (`tools.status.state approval-command`).
