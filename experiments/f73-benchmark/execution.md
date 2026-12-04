# Execution record — f73-benchmark

Retrospective (2026-12-04). Runs were made outside `tools.runs`; sources are listed instead of run ids.

## Where things are

| What | Where |
|---|---|
| Runs, DB, prompts, parsers (original pipeline) | `~/Research/firmware/firmware-73-benchmark` (`src/f73`), DB `/scratch/ananyaa/db/firmware-73-benchmark/f73.db` |
| Input binaries / asm / IR | `~/Research/firmware/Dataset`, `~/Research/firmware/Firmware_73_Benchmark/data/{asm,ir}` |
| Claude CLI runs | `~/Research/firmware/Firmware_73_ClaudeCLI_Sandbox` |
| Textbook report: code + config | `code/f73-benchmark/textbook/`, `code/f73-benchmark/config/f73_textbook.yaml` |
| Textbook report: data + LaTeX (Overleaf clone) | `reports/f73-benchmark/f73_textbook/` |
| Context notes for the report | `reports/f73-benchmark/f73_context/` |
| Model behaviour notes | `reports/f73-benchmark/model_behaviour/` |
| Pitch deck | `reports/f73-benchmark/pitch_deck/` |
| Knowledge base behind the report | `/scratch/ananyaa/f73_kb/kb.sqlite` (built by `code/f73-benchmark/textbook/kb_*.py`) |

## Deviations from the spec
- 2026-10-24: OpenRouter side of the CLI comparison = 5 genC runs (decision_log amendment).
- 2026-12-04: repo reorganised; this experiment's code and reports moved under `f73-benchmark/` folders.

## Negative results
(none recorded here; see the textbook report)
