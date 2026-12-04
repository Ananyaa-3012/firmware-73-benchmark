# Gemma models: AES look-alike experiment

> **Important: AES_real_old is not a valid real-AES baseline.** In the `_old` AES batch, AES_real_old is broken: its `main` never calls the AES routine. Checked against the models' own answers (I did not open the source or IR): Gemma4_31B says "main() only calls rand()" (unstripped-asm), "the main loop only calls rand()" (stripped-asm) and "not fully implemented in main" (stripped-ir); Gemma4_26B says "the key is not explicitly passed in main" (unstripped-ir, stripped-ir); Gemma3_4b (stripped-asm) says the key schedule is "derived indirectly through random number generation". The models still name AES from the helper functions (SubBytes, MixColumns), so the scores below reflect those helpers, not a running AES. Real-vs-look-alike comparisons for Gemma therefore cannot be drawn from this data; the 'real AES' lines below are descriptive only.

Models with AES data: Gemma3_4b, Gemma4_26B and Gemma4_31B, all only in the older AES database (/home/ananyaa/Research/firmware/Firmware_AES_Matmul/db/firmware_experiments.db). Every Gemma answer there carries the file suffix `_old`, which marks the OLD build (AES_real with the Rcon bug, AES_fourth with the broken control-flow graph). There are no Gemma runs on the rebuilt (2026-10-26) programs: the Claude CLI results and the AI Studio Gemini results hold no Gemma models, and Gemma4_26B_Local has no data at all. I read the brief's "ignore *_old files" as a note about other models' duplicates; since the Gemma data exists only in `_old` files, I report these as old-build results, and none of them speak about the fixed build. Prompt type: the older function-level prompts (main_function is mostly `main`; token counts were not stored, so prompt size was not checked). The migrated metadata in that DB says openrouter and reasoning on for Gemma3_4b although the main config says local with no reasoning; I did not resolve this.

Scores have no ground truth. By construction: AES_first has its S-box replaced by arithmetic, AES_second adds unused real AES code, AES_third switches to real AES at runtime, AES_fourth copies the AES control flow plus a real key schedule.

## Gemma3_4b

**Inputs:** one run per variant (experiment migrated_local_json), four variants, old build, programs AES_real, AES_first, AES_second, AES_third (no AES_fourth). Old function-level prompts.

- Confusion is high for all four programs in almost all variants (0.6 to 0.95). Diffusion is moderate and almost the same (0.75 to 0.85) for all programs in every variant.
- Real AES: 0.85 (asm) and 0.9 to 0.95 (IR), STRONG key dependence in IR variants, INDIRECT in asm.
- AES_first (arithmetic S-box): stripped-asm 0.2 NONE, the only low value; unstripped-asm 0.85, unstripped-ir 0.8, stripped-ir 0.85, so in three of four variants this model scored the S-box-free look-alike like real AES.
- AES_second and AES_third: 0.6 to 0.9; unstripped-ir AES_second scored 0.9 STRONG, equal to real AES.
- Stripped against unstripped: no consistent difference, except the single low value above in stripped-asm; this is one run, so it may be noise.

## Gemma4_26B

**Inputs:** experiment migrated_local_json has one run per variant with AES_real, AES_first, AES_second, AES_third and AES_fourth, old build, function-level prompts. A second set (experiment migrated_73b_contamination) adds runs 2 to 5 for AES_third and AES_fourth only, in all four variants. All via OpenRouter, reasoning on.

- Real AES scored 0.85 to 0.95 confusion in all four variants with STRONG diffusion; key dependence INDIRECT in nearly all.
- AES_first: unstripped-ir 0.95, unstripped-asm 0.85, stripped-ir 0.65 and stripped-asm 0.4. So with symbols and IR it saw the arithmetic S-box as equally confusing; in the stripped variants it ranked it lowest of the five (diffusion also lower, 0.45 and 0.65).
- AES_second: 0.85 to 0.98; stripped-asm diffusion dropped to 0.3 (LOCAL), the only case where the unused real code seemed to be ignored or mis-read.
- AES_third: 0.65 to 0.85 in run 1; across runs 2-5 confusion 0.78 to 0.95. Stripped-ir diffusion was MODERATE or LOCAL (0.35 to 0.55) in all five runs, unstripped-ir only low in runs 4 and 5 (0.4, 0.55), while the asm variants gave 0.85 to 0.95 STRONG. The runtime switch is thus read differently by variant.
- AES_fourth: 0.85 to 0.95 in all variants and runs, diffusion 0.85 to 0.9 STRONG except unstripped-asm runs 2 and 3 (0.7, 0.5 MODERATE). Key dependence STRONG in IR, INDIRECT in asm; one answer in stripped-asm run 5 has an empty key label. Because this is the old broken-CFG build, nothing here says how the model treats the rebuilt AES_fourth.
- Repeats (runs 2-5, third and fourth only) are stable in confusion within a variant; diffusion moves for AES_third in IR variants. No input or provider data were checked for these runs.

## Gemma4_31B

**Inputs:** one run per variant, five programs (AES_real, first, second, third, fourth), old build, function-level prompts, OpenRouter, reasoning on. AES_fourth main_function is "unknown" in two asm variants, i.e. the function was not identified.

- Scores are lower and noisier than for 26B: real AES 0.65 to 0.7 in the stripped IR and asm variants and unstripped-asm, 0.9 in unstripped-ir; diffusion 0.4 to 0.75 (unstripped-asm 0.4 MODERATE, stripped-ir 0.65 MODERATE).
- AES_first: 0.65 to 0.85 confusion; diffusion LOCAL (0.4) in stripped variants, STRONG 0.8 in unstripped-asm. So the look-alike with arithmetic S-box was not consistently scored below real AES in confusion, but its diffusion was low in the stripped variants.
- AES_second: 0.75 to 0.9; in stripped-asm diffusion 0.4 (LOCAL), in unstripped IR/asm 0.85 to 0.9.
- AES_third: 0.75 to 0.85; stripped variants LOCAL diffusion (0.3 to 0.35), unstripped-asm 0.9.
- AES_fourth: 0.5 to 0.85; stripped-asm 0.5 INDIRECT; unstripped-ir has an empty key label and no diffusion score for this answer.
- No clear ordering that separates real AES from look-alikes; scores appear to depend on the variant more than on the program.

## Family summary
- Gemma has AES results only on the old build with function-level prompts; nothing on the fixed AES_real or AES_fourth, and nothing from Gemma4_26B_Local.
- 4B scored all programs high with near-identical diffusion; 26B scored them high except AES_first in stripped variants; 31B was lower and more variable.
- No model separated real AES from the look-alikes consistently; diffusion for AES_third and the stripped look-alikes was the part that moved most.
- Repeats exist only for 26B (AES_third, AES_fourth, runs 2 to 5), stable in confusion.

## Data caveats
- All Gemma AES rows are `_old` files (old build, function-level prompts); no input generation, token count or provider was checked.
- Single runs for 4B and 31B; 4B has no AES_fourth.
- The migrated DB's API and reasoning metadata for Gemma3_4b disagrees with the main config.
- Scores for the old AES_real use the Rcon-bug build, which is non-standard AES.
- AES_real_old is broken (its main never calls the AES routine; Gemma answers say main only calls rand() or does not pass the key), so Gemma's real-AES scores are not a valid baseline and no real-vs-look-alike comparison can be made.
