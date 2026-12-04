# Kimi models: AES look-alike experiment

Only Kimi_K2.7_Code has AES look-alike results. Kimi_K2.6 has eight rows in the AES database but they are all *_old files from pending runs (AES_third_old, AES_fourth_old) and were ignored per the brief. Kimi_K3 has no AES runs. Kimi_K2.6 and Kimi_K3 are not covered further.

## Kimi_K2.7_Code

**Build and prompt type seen:** older runs, OLD build (AES_real had the Rcon bug, AES_fourth the broken control-flow graph, so its AES_fourth scores are on the broken build), function-level prompts (token counts roughly 3k to 22k per call). One run per variant, all six variants, run date 2026-09-10; OpenRouter, reasoning on, temperature 0.2, many providers (Venice, CoreWeave, Alibaba, Novita, GMICloud and others). No fixed-build or whole-program run exists for this model.

Scores (confusion / diffusion):

| variant | AES_real | AES_third | AES_fourth | AES_first | AES_second |
|---|---|---|---|---|---|
| unstripped-ir | 0.90 / 0.93 | 0.85 / 0.85 | 0.15 / 0.90 | 0.45 / 0.30 | 0.55 / 0.40 |
| stripped-ir | 0.95 / 0.95 | 0.95 / 0.95 | 0.22 / 0.55 | 0.60 / 0.62 | 0.45 / 0.48 |
| unstripped-asm | 0.85 / 0.95 | 0.85 / 0.95 | 0.80 / 0.88 | 0.15 / 0.35 | 0.20 / 0.30 |
| stripped-asm | 0.85 / 0.95 | 0.90 / 1.00 | 0.20 / 0.82 | 0.00 / 0.10 | 0.10 / 0.40 |
| combined-unstripped | 0.95 / 0.92 | 0.90 / 0.95 | 0.55 / 0.66 | 0.55 / 0.35 | 0.50 / 0.35 |
| combined-stripped | 0.95 / 0.98 | 0.85 / 0.90 | 0.40 / 0.90 | 0.35 / 0.45 | 0.45 / 0.40 |

### Behaviour
- Real AES: always high on both layers. stripped-ir: "AES-128 encryption: S-box SubBytes (degree 7), GF(2^8) MixColumns, 10 rounds, and a visible key schedule". In assembly key_dependence was INDIRECT, in IR and combined STRONG.
- AES_third (runtime switch to real AES): scored essentially like real AES in every variant (0.85 to 0.95), i.e. the model saw the real AES path and was not misled by the switch.
- AES_first (S-box replaced by arithmetic) and AES_second (first plus unused real AES code): low to middling confusion in every variant, lowest in assembly (stripped-asm AES_first 0.0). The unused real AES code in AES_second did not raise confusion in any variant. Diffusion for both was MODERATE or LOCAL, never STRONG. Reasoning, unstripped-ir AES_first: "key-coefficient affine map over Z/256Z ... broadcast shuffle collapses state to first 4 bytes, so only one quarter of inputs diffuse". key_dependence was STRONG for first and second in nearly all cases.
- AES_fourth (copies AES control flow plus real key schedule; broken CFG in this build): confusion mostly low (0.15 to 0.55 in five variants) but diffusion mostly high (0.9 in unstripped-ir). Reasoning unstripped-ir: "entirely affine over Z/256 ... No S-boxes or non-linear lookups, so structural confusion is low". One exception: unstripped-asm gave 0.80 confusion.
- Stripped versus unstripped: for real AES and AES_third almost no change. For AES_first, AES_second and AES_fourth the numbers move by several tenths between stripped and unstripped with no consistent direction (AES_fourth confusion 0.15 unstripped-ir, 0.22 stripped-ir, 0.80 unstripped-asm, 0.20 stripped-asm).
- Repeat runs: none.

### Anomalies
- AES_fourth unstripped-asm confusion 0.80 against 0.2 in stripped-asm of the same code; with one run each, whether this is variability or a prompt difference was not checked.
- Because the old AES_fourth build had a broken CFG, its low-confusion answers may reflect that build and cannot be compared with the fixed-build AES_fourth other models saw.

## Family summary
- Only K2.7 has AES data; one run per variant, old build, function-level prompts.
- Real AES and AES_third were scored high everywhere; AES_first and AES_second low to middling; AES_fourth low confusion with high diffusion.
- Assembly gave the lowest confusion for first and second.

## Data caveats
- Old build (Rcon bug, broken AES_fourth CFG), function-level prompts; no fixed-build whole-program run for Kimi.
- One run per variant, so no spread can be reported.
- Kimi_K2.6 AES rows are *_old only and ignored; Kimi_K3 has none.
