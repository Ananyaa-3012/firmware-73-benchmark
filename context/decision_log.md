# Decision Log

Append-only. Records *why* a choice was made — distinct from idea_log.md, which
records ideas. This is what the methods section of the paper is written from.

## Format

```
## YYYY-MM-DD — <decision, one line>
Options considered: ...
Chosen: ...
Why: ... (link evidence: paper_id, result id, verification report, expert-panel session)
Decided by: user | user + expert-panel | ...
Revisit if: ...
```

## 2026-10-24 — Pre-registration: CLI vs OpenRouter comparison (side experiment, Haiku 4.5)
Written before the new OpenRouter runs exist. Exploratory: the earlier CLI-vs-OpenRouter
numbers (genB, n=1; mean diff confusion −0.049, diffusion −0.123) were seen first.

- Question: does running Claude Haiku 4.5 via the Claude CLI change confusion/diffusion
  scores more than re-running it via OpenRouter does?
- Data: CLI = claude-haiku-4.5-cli, 5 runs (genC). OpenRouter = claude-haiku-4.5,
  3 new runs (genC, queued 2026-10-24 via `manage.py backfill --target-runs 4`); the old
  genB run (exp 40) is excluded. 10 smoke algorithms × 4 variants (stripped/unstripped × ir/asm).
- Margin ("similar"), per score layer: median over algorithm×variant cells of the SD
  across the 3 OpenRouter runs (Haiku 4.5's own run-to-run wobble). Fixed rule, computed
  by tool from the OpenRouter runs only; never from the CLI data.
- Unit: per algorithm, d = mean(CLI) − mean(OpenRouter), averaged over the 4 variants
  → 10 values per layer.
- Test: equivalence if the 90% bootstrap CI (resampling algorithms) of mean d lies
  inside ±margin; sign-flip permutation as cross-check; Holm across the 2 layers.
- Also reported: SD of d (limits of agreement), per-variant table (no p-values), Kendall
  tau-b rank agreement with CI, CLI SD vs OpenRouter SD.
- Kept and named: sha1 unstripped-asm (0.0 on all CLI runs) — analysis with and without;
  parse-error row haiku-4.5-cli idea unstripped-ir r5 confusion — with and without.
- Allowed outcomes: "equivalent within ±M (exploratory)" / "not shown equivalent
  (underpowered: CI wider than margin)" / "different (direction)". "Not significant" is
  never reported as "similar".
- Confounds remaining (setup, not channel): temperature 0.2 vs CLI default, reasoning
  setting, CLI-injected system text, retry logic. No causal claim about the channel.
- Out of scope: Haiku 5.5, Sonnet 5.5, Opus 5.5 (no OpenRouter counterpart / partial).
Options considered: margin from 3 other OpenRouter models' 5-run SD; fixed tolerance.
Chosen: Haiku 4.5's own OpenRouter run-to-run SD; compare against the 3 new genC runs only.
Why: measures the noise of the model actually compared; genC removes the prompt-version
confound; budget ($18) allows 3 runs (~$12) with a buffer. Design reviewed by stats-reviewer.
Decided by: user + stats-reviewer
Revisit if: dry run doesn't list 240 calls; any OpenRouter run fails or is partial; n=3
SD judged too unstable (then add 1 run or use the 3-model yardstick as sensitivity).

## 2026-10-24 — Amendment: OpenRouter side of the CLI comparison becomes 5 genC runs
Made at 15:20 IST, before the 2 extra runs exist and before any CLI-vs-OpenRouter statistic
was computed. Only the 3 new OpenRouter runs' raw scores had been looked at (completeness check).
Options considered: keep 3 OpenRouter runs; add 1; add 2.
Chosen: add 2 genC runs (`backfill --target-runs 6 --per-algo`), so the OpenRouter side =
the 5 genC runs from 2026-10-24 (old genB exp-40 run still excluded). Margin = median cell SD
across those 5 runs. Everything else in the pre-registration unchanged.
Why: SD from 3 values is very unstable; 5 vs 5 matches the CLI side. Measured cost of the 3
runs was $8.70 (~$2.90/run), so 2 more (~$5.80) fit the researcher's remaining budget.
Decided by: user
Revisit if: either extra run is incomplete — then analyse the complete runs and report n.
