# Experiment spec — <exp-id>

Copy to `experiments/<exp-id>/spec.md`. The spec states the settings that define
the experiment (what varies, what is fixed, budgets, seeds). After the code plan is
approved, experiment-runner writes them into `code/configs/<exp-id>*.yaml`; from then
on that config file is the source of truth for values.

## The fundamental questions
- **What is this experiment?** (one line, plain words — shown in experiments/INDEX.md)
- **Goal:** (the goal id(s) it serves, from context/goals.md — e.g. G2, or G1, G3)
- **What do we plan to infer?** (each possible outcome → the conclusion it supports)
- **How will we visualize the results?** (viz_library catalog entries; main figure; table)

## Papers this experiment builds on
(from experiment-literature-scout — filled in before the design)

| Paper | Category | What we take | Where (section / page) | Zotero folder |
|---|---|---|---|---|

Missing from our library: …

## From the expert panel
Session: `context/sessions/expert-panel__<topic-or-date>.md` (or: no panel for this experiment — say why)

- **Decisions made:** (each decision, and who made it — the researcher decides)
- **Objections this design answers:**

| Objection | Raised by | How this design answers it |
|---|---|---|

## Hypothesis
(one sentence, in the user's words)

## Variable under test
- Config key(s): `...` — values: see config

## Held fixed
(every other config key that matters; confirm later with `tools.analysis.config_report`)

## Baseline
(which config; runs first)

## Budget (equal for every run)
- Config key: `...` (time / steps / epochs)

## Frozen evaluation
(the metric code this experiment may not modify — file + commit)

## Metric
- Name: `...` — direction (set in project.yaml `analysis.metric_direction`): lower / higher

## Pre-listed comparisons
| Group | vs. baseline | Why |
|---|---|---|

## Runs per group
(n, and why — stats-reviewer design sign-off: <session link>)

## Seed plan
- **Seed key:** `...` (the config key holding the seed — `seed_sweep.seed_key` in project.yaml)
- **Starting seed:** (the value in the baseline's config)
- **Seeds now:** N (from "Runs per group") — prepared as one seed sweep of the baseline run:
  `tools.runs.runs rerun --project <root> --from-run <baseline-run-id> --random-seeds N`
  (the seed-sweep skill; the sweep's master seed and seeds are recorded in its `batch.json`)
- **Adding seeds later:** `tools.runs.runs rerun --project <root> --random-seeds M --extend <batch-id>`
  adds M seeds to that sweep — same code and settings, no new spec, plan or review
- **When we would add more:** (the condition, decided now — e.g. the CI of the mean is wider than …)

## Expected outputs and formats
- **Final metrics** — `metrics/final.json` (config `runs.metrics_final`), one JSON object per run,
  read into the results ledger:

| Key | Unit | Meaning | Direction |
|---|---|---|---|

- **Per-step history** — `metrics/history.jsonl` (config `runs.metrics_history`), one JSON object per
  line: its keys, and how often it is written
- **Figures** — file name, format (png / pdf), what each shows (main figure first)
- **Tables** — what each shows, and which tool makes it (`tools.analysis.summarize` / `compare` / `export_table`)
- **Other files** — checkpoints, artifacts: name, format, what they hold

## Output directory structure
Every run gets `experiments/<exp-id>/runs/<run-id>/` with the framework's standard contents
(`config.yaml`, `run.json`, `command.sh`, `run.sh`, and the subdirs in config `runs.subdirs`:
`logs/`, `metrics/`, `checkpoints/`, `figures/`, `artifacts/`, `env/`). What THIS experiment
adds in each:

| Path in the run folder | Contents | Format |
|---|---|---|

## Success criteria
## Negative-result criteria
(what result would count against the hypothesis)

## Known limitations
(must exist, even if empty)

## The whole plan in one place → `experiments/<exp-id>/PLAN.md`
`tools.status.experiments plan --project <root> --exp <exp-id>` stitches this spec, the code
plan, the review verdict, the run commands, the seed sweeps, the approvals and
`execution.md` into one readable `PLAN.md`. It is generated: this spec (and the other
approved documents) are the sources — editing PLAN.md changes nothing.

## After the runs → `experiments/<exp-id>/execution.md`
This spec is what the researcher approves (gate `spec:<exp-id>`), pinned to its exact
content: editing it later withdraws that approval and blocks new runs. What actually
happened — planned vs. executed runs, negative results, deviations — goes in
`experiments/<exp-id>/execution.md` (copy `experiments/EXECUTION_TEMPLATE.md`), which is
never approved or pinned.
