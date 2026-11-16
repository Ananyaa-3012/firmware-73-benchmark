# Claude models: AES look-alike experiment

The look-alikes, by construction: AES_real (genuine AES-128), AES_first (S-box replaced by arithmetic), AES_second (as first, plus unused real AES code), AES_third (runtime switch to real AES, flag decides), AES_fourth (copies AES control flow, real key schedule, arithmetic data rounds). Before the 2026-10-26 rebuild AES_real had an Rcon bug and AES_fourth a broken control-flow graph; runs made before that used the old build. No ground truth exists, so the notes say what was built in, not what is right.

Models with AES data: Claude_Sonnet_5 (old build, one run), and Claude_Haiku_5.5_CLI, Claude_Sonnet_5.5_CLI, Claude_Opus_5.5_CLI (fixed build, one run each). Claude_Haiku_4.5, Claude_Opus_5 and Claude_Opus_5_NoReasoning have no AES runs. Claude_Opus_4.7, 4.7_Fast, 4.8 and 4.8_Fast appear in the old AES database only under `*_old` program names (a different, older program set); I did not use them for judgments (see caveats).

## Claude_Sonnet_5
**Build and prompt seen:** old build (AES_real with the Rcon bug, AES_fourth with the broken control-flow graph), function-level prompts (entry `main` and the functions it calls, 4 to 30 thousand input tokens), database `Firmware_AES_Matmul/db/firmware_experiments.db`, experiment of 2026-09-10, OpenRouter via Claude Platform on AWS, reasoning on, temperature 0.2. One run, all six variants, five programs each (stripped and unstripped file names).

- **AES_real:** high in every variant (confusion 0.9 to 0.97, STRONG key dependence, diffusion 0.85 to 0.93). Stripped-asm: "f(x) implements AES: S_box substitution and GF(2^8) xtime multiplication ... key schedule pre-expands key into g_W_key".
- **AES_third:** also high everywhere (0.85 to 0.9), nearly as high as real; the flag-controlled real AES path dominates the score.
- **AES_first and AES_second:** differ strongly by variant. IR and combined: moderately high (first 0.68 to 0.85, second 0.58 to 0.85, STRONG, diffusion 0.7 to 0.88). Assembly: very low (first stripped-asm 0.18 WEAK, second stripped-asm 0.2 and unstripped-asm 0.28, diffusion about 0.2 to 0.55). The assembly prompts for these two are about half the size of the IR ones, and the model describes them as "XOR-with-key (AddRoundKey) and a byte broadcast; no S-box, ShiftRows, or MixColumns exist", while in IR it describes "multiplies secret Original_Key bytes with evolving state bytes (mod 256)". The two readings of the same program source disagree, which points to a prompt-content difference between IR and assembly rather than a stable judgment.
- **AES_fourth (broken CFG in this build):** confusion varied widely (0.32 to 0.78) and key dependence went from INDIRECT to WEAK; diffusion high everywhere (0.82 to 0.9). Combined-unstripped: "every operation ... is affine over Z/256 ... key influence is present but propagates linearly, giving WEAK key dependence despite superficial cipher structure", confusion 0.32.
- **Stripped vs unstripped:** no consistent change. The main contrast is IR versus assembly for first and second.
- **Repeat runs:** none.

## Claude_Haiku_5.5_CLI, Claude_Sonnet_5.5_CLI, Claude_Opus_5.5_CLI
**Build and prompt seen:** fixed build (post 2026-10-26 rebuild per the brief), whole-program prompts, run through the Claude CLI sandbox (`Firmware_73_ClaudeCLI_Sandbox/results_aes`), variants unstripped-ir, stripped-ir, unstripped-asm, stripped-asm (no combined), one run per model and variant (r1), five programs each, none partial. Model settings for these runs are not stored in the result files; I did not check them.

**Real AES and AES_third:** all three models score AES_real at 0.9 or more with diffusion at 0.93 or more in every variant (Sonnet 0.93 to 0.95, Haiku 0.9 to 0.92, Opus 0.9 to 0.95), STRONG key dependence except Sonnet unstripped-asm (INDIRECT). AES_third is next, at 0.8 to 0.95, because the flag-controlled real AES path dominates ("AES-128 when flag==1 ... the flag==0 path is a weak, degenerate variant", Opus unstripped-ir). The runtime switch does not lower the score noticeably.

**AES_first and AES_second (arithmetic rounds):** clearly lowest for all three models, with confusion mostly 0.15 to 0.6. All three read them as arithmetic over Z/256 without an S-box ("affine in the data ... no S-box, rotation, or table lookup", Opus unstripped-ir; "key bytes multiply state every round", Haiku). Key dependence is nonetheless STRONG in nearly every case because the key is multiplied into the state.
- **AES_second (unused real AES code):** the models see the unreachable AES code and ignore it; Haiku: "S-box and key-schedule code is unreachable", Opus: "no reachable S-box", Sonnet: "no S-box on the reachable path". Scores stay at the first-like level: Opus 0.22 to 0.35, Sonnet 0.3 to 0.45, Haiku 0.15 to 0.65.
- Diffusion differs by model: Sonnet gives first and second moderate to strong diffusion (0.6 to 0.85), Opus and Haiku mostly low to moderate (0.3 to 0.55). Everyone notes the broadcast step that discards bytes 4 to 15 ("replication discards 12 input bytes, which caps diffusion", Opus).
- Haiku unstripped-asm second is an outlier (confusion 0.65 and diffusion 0.88) beside its 0.15 in stripped-asm.

**AES_fourth (control flow of AES, real key schedule, affine data rounds):** in between, confusion 0.35 to 0.7, diffusion high (0.75 to 0.9) except Haiku stripped-asm (0.5) and Sonnet unstripped-asm (0.55). The models notice the real S-box key schedule and the affine data path: "a real S-box key schedule but an affine 3x+7 SubBytes and add-mod-256 mixing" (Sonnet unstripped-ir).

**Stripped versus unstripped, IR versus assembly:** no systematic change in ordering. For all three models the ordering real, third above fourth above first and second holds in all four variants. Assembly pushes Haiku's first and second down further and pushes a few key dependence labels from STRONG to INDIRECT.

**Repeat runs:** none (one run per model and variant), so run-to-run noise is unknown for these.

## Family summary
- Every Claude model with AES data puts AES_real and AES_third at the top and AES_first and AES_second (no S-box on the reachable path) at the bottom; AES_fourth lands in between with high diffusion.
- The unused real AES code in AES_second is explicitly recognised as unreachable and does not raise the score in the 5.5 CLI runs.
- The runtime switch in AES_third does not lower the score; the real path wins.
- Key dependence is STRONG for the look-alikes too, because the key is multiplied or added into the state, even when confusion is low.
- The old-build Sonnet 5 run shows an IR versus assembly split on first and second that is probably tied to different prompt content, not to the model.

## Data caveats
- Only Sonnet 5 (old build, function-level prompts) and the three 5.5 CLI models (fixed build, whole-program prompts) were used; the two groups are not comparable on build, prompt type or model generation.
- All have a single run per variant; the CLI runs have no combined variant.
- The old AES database's Opus 4.7, 4.7_Fast, 4.8 and 4.8_Fast entries use `*_old` names for the programs (and Opus 4.7 holds one program, AES_real_old, per variant). They are excluded as the brief says to ignore `*_old` files; I note only that the Opus 4.8 answers for AES_real_old describe a `main` that "seeds srand(time(0))" and AES_* functions that are decoys, so that older program set is not the same as the current AES_real.
- Haiku 4.5, Opus 5 and Opus 5 NoReasoning have no AES runs.
- I did not check the prompt text of the CLI runs myself; "whole-program" comes from the brief.
