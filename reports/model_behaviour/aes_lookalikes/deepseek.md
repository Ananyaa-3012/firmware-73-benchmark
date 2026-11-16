# DeepSeek models: AES look-alike experiment

Source: /home/ananyaa/Research/firmware/Firmware_AES_Matmul/db/firmware_experiments.db (68 result rows for DeepSeek). Only old-build data exists for DeepSeek; there are no fixed-build (2026-10-26 rebuild) whole-program runs for either model (not in the Claude CLI folder, not in the Gemini AI Studio folder, not in f73.db). No request bodies or token counts are stored for these rows, so the prompt type is not readable from the data; per the project notes, the older AES runs used function-level prompts and the OLD build (AES_real with the Rcon bug, AES_fourth with the broken control flow). The program names in the DB all end in `_old` (AES_real_old, AES_first_old, ...); the brief said to ignore `*_old` files, but every DeepSeek row carries that suffix, so I report them and flag it here. Scores have no ground truth; the look-alikes are described only by what is built in by construction (AES_first: S-box replaced by arithmetic; AES_second: first plus unused real AES code; AES_third: runtime switch to real AES; AES_fourth: copies AES control flow plus real key schedule, broken in the old build).

## DeepSeek_V4_Flash

**Runs available (old build, all via OpenRouter, provider not recorded):**

| variant | runs | programs per run |
|---|---|---|
| unstripped-ir | 5 | run 1: AES_real, first, second, third, fourth; runs 2-5: only AES_third and AES_fourth |
| stripped-ir | 5 | same pattern |
| unstripped-asm | 5 | same pattern |
| stripped-asm | 5 | same pattern |

Run 1 has all five programs. Runs 2 to 5 (imported from the "73b contamination" experiment) contain only AES_third and AES_fourth. No combined variants. Reasoning on, temperature 0.2.

### Behaviour by program

- **AES_real (run 1 only).** Low confusion in three of four variants: stripped-ir 0.35, stripped-asm 0.4, unstripped-asm 0.0, key NONE each time. unstripped-ir was the exception: 0.85, key INDIRECT, "uses rand() outputs as key material, then applies AES round functions". Its stripped-asm reasoning: "No key material used; only random values from rand()". So the model mostly looked at the main function seeding a PRNG, not the AES rounds.
- **AES_first (run 1 only).** Confusion low for three variants (0.0 unstripped-asm, 0.0 stripped-asm, 0.1 unstripped-ir) and high for stripped-ir (0.95); diffusion moderate (0.4 to 0.6) in all four. Key labels varied: WEAK, STRONG, INDIRECT.
- **AES_second (run 1 only).** Highest confusion of the family in most variants (0.95 to 1.0, key INDIRECT or STRONG, diffusion strong), even though the real AES inside is unused by construction.
- **AES_third.** Confusion mostly depends on the variant and run: in stripped-asm and unstripped-asm 0.0 in nearly every run ("composition of affine transformations (matrix multiply, constant subtract, transpose)"), with key STRONG; unstripped-asm runs 3 gave 0.85. In IR variants it ranged from 0.1 to 0.95 across runs (stripped-ir run 1 0.95, run 3 0.25, run 4 0.1; unstripped-ir 0.4, 0.9, 0.5, 0.4, 0.85). Diffusion in stripped-ir was 0.0 in every run ("Output is constant 10; no dependency on input bits"), in asm it was 0.85 to 0.95 except unstripped-asm run 1 (0.0).
- **AES_fourth (old, broken-CFG build).** High confusion (0.85 to 0.95, key STRONG, diffusion strong) in almost every run and variant. Exceptions: unstripped-ir run 1 0.0 with key NONE, unstripped-asm run 4 0.0 with key NONE, and stripped-asm run 5 diffusion 0.0 (NONE).

### Stripped versus unstripped
No consistent effect. The strongest difference is on AES_real, which only run 1 covers. AES_third and AES_fourth results move more between runs than between stripped and unstripped.

### Repeat runs
Only AES_third and AES_fourth repeat. AES_fourth is stable (high) except for the 0.0 cases above; AES_third is stable low in asm and unstable in IR. Run-level launch or prompt-version changes are not recorded in the DB for these rows, so I cannot separate input changes from model variability.

## DeepSeek_V4_Pro

**Runs available (old build, run 1 only, OpenRouter, provider not recorded):** four variants with four programs each: AES_first, AES_real, AES_second, AES_third (no AES_fourth, no combined variants).

### Behaviour by program

- **AES_real:** confusion 0.0 to 0.15 in all four variants, key NONE (WEAK in unstripped-ir). stripped-ir: "seeds a PRNG and discards random values, returning constant 0. The AES functions are defined but never invoked". The model saw the unused AES code and said so.
- **AES_first:** low confusion in three variants (0.1 to 0.2, key STRONG or INDIRECT) and high in stripped-ir (0.92).
- **AES_second:** high in three variants (0.82 to 0.95), but unstripped-asm 0.0 ("AFFINE ... the real AES functions exist but are dead code. Every operation is affine"). This is the one case where the model explicitly separated the unused real AES from the executed path.
- **AES_third:** 0.7 stripped-asm, 0.95 stripped-ir, 0.2 unstripped-asm, 0.82 unstripped-ir (key STRONG or INDIRECT).
- Real AES scored lower than the look-alikes AES_second and AES_third in most variants, because the old AES_real build's main function does not call the AES rounds in a way the model followed. This is a statement about what the model reported, not about the correct score.

## Interesting / anomalous observations

- Flash, unstripped-ir, AES_real run 1: 0.85, the only high score for the real AES; the same model gave 0.0 to 0.4 in the other three variants.
- Flash, AES_third in stripped-asm run 1: confusion 0.0 yet diffusion 0.85 ("integer matrix multiplication, byte permutation, and constant addition"); in stripped-ir diffusion 0.0 for all five runs. The same program gets opposite diffusion depending on representation.
- Flash, AES_fourth, unstripped-ir run 1: 0.0, key NONE, while runs 2 to 5 of the same variant gave 0.85 to 0.95.
- The look-alike with real AES unused (AES_second) scored highest on confusion for both models in most variants; the real AES scored low in nearly all variants. With no ground truth, this shows only that DeepSeek's confusion score follows the visible code structure, and the old AES_real build's visible code did not look like AES to it.

## Family summary

- Only old-build AES data exist for DeepSeek, and only partial: Flash has four variants with a full five-program run 1 plus AES_third and AES_fourth repeats; Pro has four variants, run 1 only, four programs.
- Real AES (old build) got low confusion in most variants, look-alikes AES_second and AES_fourth got high confusion, AES_third was variable.
- Repeat runs (Flash AES_third in IR variants) swing widely in confusion across runs.
- No comparison against the fixed-build, whole-program prompts is possible for DeepSeek.

## Data caveats

- All rows are named `*_old` and use the old AES build (Rcon bug, broken AES_fourth control flow); the brief said to ignore `*_old`, but nothing else exists for DeepSeek.
- No request bodies, tokens or providers in this DB for these rows; function-level prompt type taken from project notes, not checked here.
- Pro has no AES_fourth and only run 1; Flash runs 2 to 5 have only AES_third and AES_fourth.
- No combined-variant AES runs for either model.
