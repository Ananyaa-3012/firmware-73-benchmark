# firmware-73-benchmark

A research project run with the research-pipeline framework at
`/home/ananyaa/shru_researcher`.

Before doing anything:
1. Read `/home/ananyaa/shru_researcher/ORCHESTRATOR.md` (entry point and flow).
2. Read this project's `context/STATUS.md` (current state, one page). Do not read
   the whole `context/sessions/` history unless STATUS.md points you to an entry.
3. Framework conventions live in `/home/ananyaa/shru_researcher/shared/`. Tunable values live in
   `/home/ananyaa/shru_researcher/config/pipeline.yaml`, overridden by this project's
   `project.yaml`, never in code.

Framework tools run from the framework root, pointed at this project:
`cd /home/ananyaa/shru_researcher && "$RESEARCH_PIPELINE_ENV/bin/python" -m tools.<tool> --project /home/ananyaa/research-projects/firmware-73-benchmark`

Two rules a guard hook (`.claude/hooks/guard.py`) enforces:
- Experiments are run by the researcher, never by Claude: `tools.runs.runs prepare`
  creates the run folder and prints the command for them to run in their terminal.
- Approvals are the researcher's, typed in their own terminal: get the command with
  `tools.status.state approval-command`, hand it over, then `check-approval`.
  Never edit `context/state.json` by hand.

Also: an approved `experiments/<exp>/spec.md` is never edited — what actually happened
goes in `experiments/<exp>/execution.md`; and `project.yaml` can't change the locked
settings (approvals, reviews, clean git, gates — `locked_keys`), so never try to get past
a refusal by editing it: tell the researcher.

## Behavioral rules (always enforced — the researcher's standing instructions)

- Do what has been asked; nothing more, nothing less.
- Never create a file unless it is necessary for the goal; always prefer editing an
  existing file to creating a new one. Read a file before editing it.
- Never create documentation or markdown files (`*.md`, READMEs) unless the researcher
  asked for them. This project's md files are the ones the framework's layout defines
  (`/home/ananyaa/shru_researcher/shared/CONTEXT_STORE.md`); don't add others. The whole literature
  survey is one file, `literature/survey.md` (plus the Obsidian notes in `knowledge/`).
- Never save working files, notes or tests to this project's root. Code in `code/`
  (tests in `code/tests/`), configuration in `code/configs/` and `project.yaml`, papers in
  `papers/`, documents in the folders the layout names (`context/`, `literature/`,
  `experiments/`, `paper/`, `reports/`). The root holds only `CLAUDE.md`, `project.yaml`
  and `.gitignore`.
- After starting sub-agents, wait for their results; don't keep polling their status.
- Never commit secrets, credentials or `.env` files.
