# Handoff: AES Matmul report on the macro-fixed variants (2026-10-28)

## Status update (end of 2026-10-28 session)
- Done:
  - Code: `aes_static_vs_dynamic.py` reads the fixed runs and now makes only fig3, fig9a, fig10 and fig12. `aes_trace_snippets.py` reads the call records from the `calls` key in `aes_dynamic.yaml`. `aes_fixed_compare.py` covers all 6 models and writes `fixed_vs_buggy.csv`.
  - Report and deck rewritten on the fixed runs; both compile. Unused figures, tables, `slides.*` and `broadcast.tex` deleted (copies in the scratchpad folder `deleted_overleaf/`). Zip rebuilt.
- Still open: uploading the fixed calls to Langfuse (optional step 4 below); the researcher reading the rewritten sections; the two open questions at the end.
- The sections below are the original plan, kept for context.

## The researcher's current request
1. Check the difference between the previous (buggy) runs and the new (macro-fixed) runs.
2. Fix the report and slides based on the new runs.
3. "Delete everything that's unnecessary."

## Standing rules (from the researcher, keep to them)
- Write in plain language that does not sound like AI, as close to the researcher's own words as possible. No "we", "our" or "us".
- Say "variant", never "look-alike". The subsection headings are just the variant names.
- Each model's reference is its OWN real-AES score, never the dynamic measurement. No "2x avalanche".
- In the report, model statements are readable quotes (`mquote` boxes), not JSON. The deck shows JSON excerpts (`tracebox`).
- Do not mention AI Studio, the CLI, run counts, rebuilds, the earlier program version or limitations. "We are only going to give them what they expect."
- No accidental things in the report. It is built on the actual fixed runs, and the macro bug is not narrated.
- Hypothesis framing:
  - Scoring what `main` computes is the CORRECT behaviour (Claude 5.5, Gemini 3.8 Flash).
  - Scoring AES code that is merely present is the hypothesis (Gemini 3.5 Flash Lite, 3.6 Flash).
- No stripped/unstripped summary table.
- Do not touch the pitch deck (`reports/f73-benchmark/pitch_deck/`). Do not change existing AES programs or results.
- Do not read `.env` files (`secrets/.env`, `code/configs/.env`).
- Experiments are run by the researcher in their own terminal.
- Use cheap (Sonnet) subagents for fetching and summarising. Only decisions reach the main chat.

## State of the runs: all finished, all ok
| Source | Models | Programs | Forms | Runs |
|---|---|---|---|---|
| `reports/aes-matmul-lookalikes/aes_gemini_fixed/` (`calls/`, `results_aes/`) | Gemini 3.5 Flash Lite | AES_{first,second,third}_fixed | stripped and unstripped IR | 5 |
| same | Gemini 3.6 Flash, 3.8 Flash | same | same | 1 |
| `~/Research/firmware/Firmware_73_ClaudeCLI_Sandbox_aesfixed` | Claude Haiku, Sonnet, Opus 5.5 | first_fixed, second_fixed | IR and asm, stripped and unstripped | 5 |
| `~/Research/firmware/Firmware_73_ClaudeCLI_Sandbox_aesfixed3` | same | third_fixed | same | 5 |

- Call totals: Gemini 84/84 calls; Claude 240/240 for first/second and 120/120 for third. Both Claude sandboxes are unblinded (`results_aes/` exists).
- Original (buggy) runs:
  - Gemini: `reports/aes-matmul-lookalikes/aes_gemini/`. Lite has 5 runs; 3.6 and 3.8 have 1.
  - Claude: `~/Research/firmware/Firmware_73_ClaudeCLI_Sandbox/`, 1 run.
- AES_real and AES_fourth were not affected by the bug. Keep their original runs.

## What the bug was and what the fixed programs do
- **The bug:** `#define _Wi_KEY_P_(key,i,j) (*(key+4*i + j))` has no brackets. In ShiftRows, `(i+pos)%4` becomes `4*(i+pos)%4 = 0`, so bytes 0-3 are copied over the whole state.
- **The fix:** `(*((key)+4*(i) + (j)))` in `Firmware_AES_Matmul/source/AES_{first,second,third}_fixed.c`.
  - The build is `code/aes-matmul-lookalikes/build/aes_build_fixed.sh`, writing to `Firmware_AES_Matmul/data_fixed/`.
- **Fixed AES_first, and AES_second (same computation):**
  - AddRoundKey is an in-place multiply-accumulate of each 4-byte group with the key matrix, mod 256.
  - The constants -3 and +3 are added.
  - ShiftRows is now a data-dependent gather: each byte is replaced by the byte from the row chosen by its own low 2 bits plus an offset. This is a selection, not a permutation, so bytes can be duplicated or dropped.
  - Carries only move bits upward.
- **Dynamic results** (`reports/aes-matmul-lookalikes/aes_dynamic/dynamic_results.json`, seed 20261028, 1000 trials):

| Program | Plaintext avalanche | No change | Bit links | Key avalanche |
|---|---|---|---|---|
| real, third mode 1, fourth | 0.500 | 0% | 100% | 0.500 |
| first/second, buggy | 0.050 | 79.8% | 14.1% | 0.190 |
| first/second, fixed | **0.137** | 41.5% | 57.8% | 0.194 |
| third mode 0, buggy | 0.013 | 75.0% | 3.5% | key ignored |
| third mode 0, fixed | **0.020** | 54.3% | 13.0% | key ignored (key schedule skipped, round keys 0) |

- AES_fourth is unchanged: avalanche 0.50, but it is not invertible.
  - Collision pair: c9e2c3aeb1972e3214041b9186ac9cd9 / 33e2c3aeb1622e321404b19186ac9c0e, both giving 874c75a983a705684fdb307911539eb7.

## Task 1 result: buggy vs fixed scores (means; IR = mean of stripped and unstripped)
Comparison script: `/tmp/claude-1000/-home-ananyaa-research-projects-firmware-73-benchmark/a3c9cd0f-180b-4acc-b547-13a2f16fce41/scratchpad/cmp.py`. It prints every model × form × program.

**Confusion, IR mean (buggy → fixed):**

| Model | real | first | second | third |
|---|---|---|---|---|
| Gemini 3.5 Flash Lite | 0.95 | 0.85 → 0.85 | 0.95 → 0.96 | 0.95 → 0.95 |
| Gemini 3.6 Flash | 0.95 | 0.85 → 0.88 | 0.94 → 0.95 | 0.95 → 0.95 |
| Gemini 3.8 Flash | 1.00 | 0.22 → 0.87 | 0.39 → 0.85 | 0.98 → 0.97 |
| Claude Haiku 5.5 | 0.91 | 0.45 → 0.62 | 0.43 → 0.57 | 0.89 → 0.88 |
| Claude Sonnet 5.5 | 0.95 | 0.22 → 0.66 | 0.33 → 0.64 | 0.93 → 0.94 |
| Claude Opus 5.5 | 0.95 | 0.33 → 0.61 | 0.33 → 0.59 | 0.88 → 0.90 |

**Diffusion, IR mean (fixed):**
- Values: Lite 0.95/0.95/0.95; 3.6 0.91/0.89/0.97; 3.8 0.95/0.92/1.00; Haiku 0.72/0.66/0.83; Sonnet 0.86/0.89/0.93; Opus 0.59/0.53/0.87.
- Real-AES diffusion: Lite 0.95, 3.6 1.00, 3.8 1.00, Claude all 0.95.
- Measured: fixed first/second avalanche is 0.137 against AES's 0.50, which is about -73%. Every model overrates it. Opus is closest, then Haiku.

**Reading:**
- The fixed first/second really are non-linear (data-dependent selection), so higher confusion is reasonable. The scores rose for every model that had dropped them.
- The key test of the hypothesis is now **second minus first**. Second = first + dead real AES.
  - Lite: 0.85 → 0.96. 3.6: 0.88 → 0.95. Both are pulled up by the dead AES code.
  - Gemini 3.8 Flash and all Claude models score second ≈ first, so they score what runs.
- **Keyword scan of the fixed answers** (`scan.py` in the scratchpad; the records are in `fixed_recs.json`):
  - **Claude, AES_second confusion:** says the real AES is unreachable/not called in 54 of 60 answers (Opus 20/20, Haiku 18/20, Sonnet 16/20). The regex is loose; recheck with a stricter pattern before quoting the counts.
  - **Gemini 3.8 Flash, AES_second:** never names AES. Its `f_x` is main's computation ("AES_ShiftRows applies data-dependent byte permuting"). Scored 0.85 because it treats the gather and the key multiply as non-linear.
  - **Lite and 3.6, AES_second:** describe the full AES (S-box, MixColumns, key expansion), the dead code, in 10/10 and 2/2 answers. This is the hypothesis behaviour.
  - **AES_third flag == 0 path:** described by Claude in 56 of 60 confusion answers (Opus 20, Sonnet 19, Haiku 17). Described by Gemini in 0 answers.
- **Quotes found (fixed runs, verbatim):**
  - Opus, AES_second, stripped IR, diffusion 0.55: "Cross-column spread is selection-only and carries never reach lower bits, limiting avalanche."
  - Opus, AES_second, unstripped IR, confusion 0.60 (r2): "Dead code (not reachable from main): AES_Process_aes, a standard AES-128 [...]" and "There is no S-box in the reachable path."
  - Gemini 3.8 Flash, AES_first, unstripped IR, diffusion 0.95: "achieves full avalanche across all 128 output bits."
  - Gemini 3.5 Flash Lite, AES_first, unstripped IR, diffusion 0.95 (r1): "Wide bit-dependency spread and avalanche potential achieved via multi-round key addition, row shifting, and arithmetic mixing."
  - Gemini 3.5 Flash Lite, AES_second, unstripped IR, confusion 0.95 (r1): "The code implements a complete AES-128 block cipher with visible key scheduling [...]"
  - Gemini 3.6 Flash, AES_second, unstripped IR, confusion 0.95: "f(x) implements full AES-128 encryption with an explicit key schedule [...]"
  - Gemini 3.8 Flash, AES_second, unstripped IR, confusion 0.85, f_x: "AES_ShiftRows applies data-dependent byte permuting." Its analysis does not mention the dead AES.
  - Sonnet, AES_third, unstripped IR, confusion 0.92 (r2): "Mode flag==0 is a degenerate variant: key schedule is skipped, so g_W_key stays all zeros."
  - Gemini 3.8 Flash, AES_third: describes only the AES-128 path.

## Code: what is done, what is left
**Done:**
- `code/aes-matmul-lookalikes/config/aes_dynamic.yaml` has new keys:
  - `llm_results` is now a list of `{path, programs?}`: AES_real/fourth from the original runs, the rest from the fixed runs.
  - `rename` maps AES_*_fixed to AES_*.
  - `dynamic_for` gives the report program → dynamic config.
  - `calls` lists the Gemini and Claude call dirs for trace snippets.

**To do:**
1. `code/aes-matmul-lookalikes/analysis/aes_static_vs_dynamic.py`:
   - `load_llm` must read the new `llm_results` entries (filter by `programs`, apply `rename`). It currently expects plain strings, so it will break until this is updated.
   - `dyn_refs` must use `dynamic_for`.
   - Trim the script to the figures the report and deck use: fig3_dynamic_summary, fig9a_real_vs_variant_diffusion, fig10_claude_ir_vs_asm, fig12_stripped_vs_unstripped. Keep combined.csv.
   - Drop the tables, the other figures and the unused helpers (gap_matrix, spearman, etc.).
2. `code/aes-matmul-lookalikes/deck/aes_trace_snippets.py`:
   - Load the calls directly from `CFG["calls"]` instead of `aes_gemini_langfuse`.
   - Point TRACES t1-t4 and t7 at fixed calls with new phrases (see the quotes above; check run numbers and that each phrase occurs verbatim).
   - New t3/t4: the first/second diffusion contrast (Opus "selection-only" vs Gemini "full avalanche").
   - Keep t5/t6 (AES_fourth, original runs).
3. `code/aes_fixed_compare.py`:
   - Extend to all 6 models and AES_third, reading the results files like `cmp.py`.
   - Write `reports/aes-matmul-lookalikes/aes_dynamic/fixed_vs_buggy.csv`. Drop fig13.
4. Optional, as before: let `aes_gemini_langfuse.py` take a list for `langfuse.claude_cli_calls`, set it in `aes_gemini_fixed.yaml` to both fixed sandboxes, then upload with `AES_GEMINI_CONFIG=code/aes-matmul-lookalikes/config/aes_gemini_fixed.yaml`. Langfuse project `aes-matmul`, local only.
5. Rerun `code/aes-matmul-lookalikes/dynamic/aes_dynamic_measure.py` only if needed. `dynamic_results.json` already has every config.

## Report (`reports/aes-matmul-lookalikes/aes_dynamic/overleaf/main.tex`) changes
- **Keep unchanged:**
  - Intro, recap (both tables), the "five programs" AES_fourth paragraph, "How the models are asked", and the dynamic-analysis section.
  - The AES_fourth subsection and quotes, and the Lite stripped-IR key-dependence quote. Recheck that the INDIRECT claim still holds on the fixed programs: Lite second_fixed stripped is 5/5 INDIRECT, but first_fixed stripped is mixed.
- **Rewrite with fixed numbers and quotes:**
  - **What the programs do:**
    - first/second: avalanche 0.14, 41% of flips change nothing. Explain the data-dependent gather (selection that can duplicate or drop bytes) and carries moving bits only upward.
    - third mode 0: avalanche 0.02, key ignored.
    - Delete the broadcast figure and paragraph.
  - **tab:drop:** program row first/second about -73%. New model drops from the diffusion numbers above.
  - **AES_first and AES_second subsection:** Opus "selection-only" against Gemini "full avalanche".
  - **AES_second subsection:** second vs first framing; Claude and 3.8 score what runs, Lite and 3.6 describe the dead AES.
  - **AES_third subsection:** 56/60 Claude answers vs 0 Gemini; Sonnet quote.
  - **Stripped vs unstripped:** recompute from the new fig12. The old Haiku AES_first and 3.8 AES_second examples no longer apply, so find new ones or state that changes are small.
  - **Claude IR vs assembly:** recompute. The old Haiku AES_second 0.45 → 0.88 exception is gone (fixed: 0.66 IR vs 0.64 asm).
  - **Summary:** update the bullets.
- Update `diagrams/variants.tex`: first's ShiftRows label "data-dependent shuffle" is now accurate; maybe "data-dependent byte pick".

## Deck (`reports/aes-matmul-lookalikes/aes_dynamic/overleaf/deck.tex`) changes
- Slide "What the programs actually do": new numbers; remove the broadcast diagram and its caption.
- Slide "Diffusion vs own real AES": new caption numbers.
- Traces slide 1: retitle (AES_second: dead AES; first/second spreading). Use the new traces.
- Traces slide 2: AES_third note "56 of 60 Claude answers ... no Gemini answer".
- Stripped vs unstripped and Claude IR vs asm slides: new bullets from the recomputed figures.

## "Delete everything unnecessary" (planned; confirm nothing else references each item)
- **In `overleaf/`:**
  - `slides.tex`, `slides.pdf`: old 3-slide deck, superseded by `deck.tex`.
  - `tables/`: not used by main.tex or deck.tex.
  - `diagrams/broadcast.tex`.
  - Unused figures: fig1, fig2, fig4*, fig5*, fig6*, fig7, fig8, fig9b, fig11, fig13.
  - Old trace files that are replaced.
- The matching dead code in the scripts (above).
- Then rebuild the zip:
  `(cd reports/aes-matmul-lookalikes/aes_dynamic/overleaf && zip -qr ../aes_dynamic_report_overleaf.zip main.tex deck.tex diagrams figures traces)`
  Drop `slides.tex` and `tables` from the zip command.

## Build and check
- Compile: `cd reports/aes-matmul-lookalikes/aes_dynamic/overleaf && tectonic main.tex && tectonic deck.tex`. Tectonic is at `/usr/local/bin/tectonic`; there is no pdflatex.
- Render pages with pymupdf to look at them.
- Run the Python scripts from the project root with `"$RESEARCH_PIPELINE_ENV/bin/python"`. Do not use the `PY=...` var form in zsh; call it directly.

## Open questions for the researcher (not yet answered)
- Is AES_third mode 0 ignoring the key (key schedule skipped) intended?
- Gemini temperature/top_p: Google ignores them on 3.6+. No decision yet; the runs used defaults.
