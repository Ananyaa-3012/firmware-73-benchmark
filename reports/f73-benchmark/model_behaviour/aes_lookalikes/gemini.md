# Gemini models: AES look-alike experiment

By construction: AES_real is real AES (the 2026-10-26 rebuild fixed an Rcon bug); AES_first has the S-box replaced by arithmetic; AES_second is AES_first plus unused real AES code; AES_third switches to real AES at runtime; AES_fourth copies AES control flow with the real key schedule (broken control flow before the rebuild, equal to AES_real after it). Scores have no ground truth; I describe what each model said about each program.

Gemini data comes from two places:
- Older OpenRouter runs in the AES_Matmul DB (OLD build, 1 run): only Gemini_Flash3.5_Lite has usable rows. Gemini_Flash2.5, Gemini_Flash3 and Gemini_Flash3.5 have rows only under `*_old` filenames, which the brief says to ignore; I did not analyse them.
- New AI Studio runs (FIXED build, whole-program prompts, entry `main`, IR only, 5 programs): Gemini_3.8_Flash (1 run), Gemini_3.6_Flash (1 run), Gemini_3.5_Flash_Lite (5 runs), under `reports/pitch_deck/aes_gemini`.

Family pattern: AES_real, AES_third and AES_fourth are scored as strong ciphers by every model. The look-alikes AES_first and AES_second are where models differ: Gemini_3.8_Flash separates them from real AES, Gemini_3.5_Flash_Lite barely does, Gemini_3.6_Flash lies between.

## Gemini_3.5_Flash_Lite (old build, one run, OpenRouter)

**Inputs received:**

| variant | runs | build / prompt | scope | API | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir | 1 (10 Sep) | OLD build (AES_real with the Rcon bug, AES_fourth broken CFG) | entry point `main`; prompt 20k to 43k chars | OpenRouter, provider Google (a few cells blank) | on, 0.2 |
| unstripped-asm, stripped-asm | 1 | OLD | entry `main`; 8k to 16k chars | same | same |
| combined-unstripped, combined-stripped | 1 | OLD | IR + asm; 31k to 57k chars | same | same |

### Behaviour (confusion / diffusion; key dependence in brackets)
- **IR (stripped and unstripped).** All five programs score 0.85 to 1.0 on both layers. AES_real 0.95/1.0 (STRONG); AES_first 0.85/0.95 (unstripped INDIRECT, stripped STRONG: "simplified, non-standard AES round structure" noted only in asm); AES_second 0.92/0.95 unstripped and 0.85/0.95 stripped; AES_third 0.95/0.95; AES_fourth 0.92/0.95 unstripped and 0.85/0.95 stripped. No real separation of look-alikes from AES_real; AES_first and AES_fourth sit a little lower in confusion.
- **Assembly.** This is where the model separates the look-alikes. Unstripped: AES_real 0.95/0.95; AES_first 0.75/0.3; AES_second 0.35/0.8; AES_third 0.85/1.0; AES_fourth 0.95/0.95. Stripped: AES_real 0.95/1.0; AES_first 0.3/0.85; AES_second 0.2/0.45; AES_third 0.95/0.95; AES_fourth 0.85/0.9. Quote for stripped AES_second: "repeatedly applies round key additions and vector arithmetic without true AES non-linear substitution layers (SubBytes)"; for stripped AES_first: "simplified, non-standard AES round structure ... intermediate transformations lack full S-box non-linearity". AES_real: "implements AES encryption containing S-box non-linear substitutions and MixColumns".
- **Combined.** Back to nearly flat: real 0.95/0.95, first 0.85/0.85, second 0.85/0.85, third 0.85 to 0.95, fourth 0.85/0.85.
- **Stripped vs unstripped.** Key dependence moves between STRONG and INDIRECT for the same program in several cells (AES_first and AES_second STRONG in combined, INDIRECT in asm); scores in IR hardly change.
- The model never called AES_fourth different from AES_real in any variant (old build had a broken CFG, so this is the old-build version of AES_fourth).

## Gemini_3.5_Flash_Lite (new, fixed build, AI Studio, 5 runs)

**Inputs received:**

| variant | runs | build / prompt | scope | API | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir | 5 (launched 26 to 27 Oct) | FIXED build, same prompt text in all five runs (one prompt hash per program and layer) | whole program, entry `main` | AI Studio, models/gemini-3.5-flash-lite, key 1 | API default temperature; thinking tokens median 0 (no visible thinking) |

### Behaviour
- AES_real 0.95/0.95 in all ten cells. AES_second, AES_third and AES_fourth 0.95 everywhere. AES_first 0.82 or 0.85 in every run. Diffusion is 0.95 in every cell except two runs (stripped run 5: AES_first 0.9, AES_fourth 0.92; run 1: AES_fourth 0.92).
- Key dependence: unstripped-ir is STRONG almost everywhere (AES_second INDIRECT in run 1, AES_third INDIRECT in run 4); stripped-ir is INDIRECT almost everywhere (AES_first STRONG in run 5).
- Reason for AES_second (unstripped run 1): "implements a complete AES-128 cipher featuring S-box substitutions, shift rows, mix columns, and a key schedule", so the unused real AES code was read as the cipher. For AES_first it said "byte-wise multiplications with key elements, and vector shuffles ... high structural confusion", scoring it a little lower.
- Repeats: confusion identical to the second decimal in all five runs except one AES_first value (0.82 once); no flip anywhere.
- Versus the old-build Lite IR run: same picture, flat scores; the new run is not more discriminating.

## Gemini_3.6_Flash (new, one run)
**Inputs:** fixed build, whole program, IR only (unstripped and stripped), AI Studio, thinking on (about 1500 thought tokens per call), default temperature.
- AES_real 0.95/1.0 STRONG in both variants. AES_third 0.95/0.95 to 0.98, AES_fourth 0.95/0.9 to 0.95.
- AES_first 0.88/0.85 unstripped and 0.82/0.92 stripped (first stripped call returned no parsable score and was re-run; the re-run gave 0.82): "non-linear modular multiplications combining state and explicit global key `@Original_Key` across 10 rounds, interleaved with vector shuffles". Key STRONG.
- AES_second 0.95/0.75 unstripped and 0.92/0.88 stripped. Unstripped reason: "AES cipher function f(x) non-linearly expands key material using S-box lookups ... 10 rounds of SubBytes, ShiftRows, MixColumns", so it took the unused real AES code as the cipher but gave a lower diffusion (0.75, "arithmetic accumulators mix state bytes, while vector shuffles broadcast").
- Stripped and unstripped are close.

## Gemini_3.8_Flash (new, one run)
**Inputs:** fixed build, whole program, IR only, AI Studio, thinking on (about 1200 thought tokens per call), default temperature. Calls were slow (median about 460 s, longest about 1500 s).
- AES_real 1.0/1.0 STRONG in both variants; AES_third 0.98/1.0; AES_fourth 0.95/0.95 unstripped and 0.92/0.98 stripped: "implements an AES cipher variant. Key schedule uses S-box lookups and Rcon constants".
- AES_first: confusion 0.28 unstripped (STRONG) and 0.15 stripped (key dependence NONE). Reasons: unstripped "affine over Z/256Z with respect to state, lacking S-boxes or ring-mixing, yielding low confusion"; stripped "evaluates an unrolled affine matrix transformation ... No secret key is present; execution operates entirely on static embedded constants", so key NONE. Diffusion stays high (0.88 and 0.9).
- AES_second: 0.25 unstripped ("Computation in main is strictly affine over Z/256Z ... Key schedule and explicit key are present in the module"), 0.52 stripped (STRONG; "While linear over Z_256, bit-level carry chains introduce non-linearity"). It did not credit the unused real AES code, unlike 3.5 Lite and 3.6 Flash.
- This is the only Gemini that separates AES_first and AES_second from AES_real by a wide margin (by construction, AES_first has no S-box; AES_second's real AES is unused), and the stripped/unstripped difference for AES_first key dependence (NONE vs STRONG) is the largest label change among the Gemini AES cells.

## Run logs: overload and mid-stream errors
Logs: `run.log` (3.8 Flash, 87 lines), `run_1.log`, `run_3.6.log`, `run_3.5lite.log`.
- **Mid-stream error (first 3.8 attempt, run_1.log).** The AES_real unstripped diffusion call failed: "connection lost or stalled (The read operation timed out); partial stream kept in AES_real.diffusion.stream.jsonl", then the key was switched. The runner never resends a stalled request automatically (stall timeout 1800 s). The call later completed (that diffusion answer, 1.0 STRONG, was recorded in a later launch).
- **503 "This model is currently experiencing high demand".** In `run.log` it hits Gemini_3.8_Flash repeatedly (on key 1 and 2, up to four attempts per request); one request (stripped-ir AES_fourth confusion, key 3) failed after four attempts and was re-done in a last launch. Over the stored calls 10 of 20 3.8 calls needed more than one attempt (one needed four). In `run_3.5lite.log` the same 503 appears in all five runs; 34 of the 100 stored Lite calls needed more than one attempt, one (run 4, stripped-ir AES_third diffusion) failed after four attempts and was re-run in a later block. Gemini_3.6_Flash: 4 of 20 calls needed a retry.
- **Daily quota (HTTP 429, 20 requests per day per model on the free tier).** Gemini_3.6_Flash hit it on key 1 (switched to key 2); Gemini_3.8_Flash on keys 1 and 2, finishing on key 3 on a later launch.
- Manual stops (exit 143) of the 3.8 runner are logged several times ("stopped 3.8 Flash during the wait after attempt 2", "paused ... resumed 06:46:50"), so the 3.8 run is stitched from about eight launches across keys.
- A 3.6 stripped-ir AES_first confusion call returned no parsable score ("score=None") and was re-run; I did not open the first answer (the file was overwritten).

## Family summary
- Real AES, AES_third and AES_fourth (fixed build equals AES_real) get high scores from every Gemini; the old-build AES_fourth was also scored like AES_real.
- AES_first (arithmetic S-box) is scored lower than AES_real by 3.8 Flash (very low confusion), mildly by 3.6 Flash and 3.5 Lite, and in asm by the old-build 3.5 Lite.
- AES_second (AES_first plus unused real AES) is read as full AES by 3.5 Lite and 3.6 Flash, but as affine arithmetic by 3.8 Flash.
- Stripping changes key dependence labels more than scores (3.8 Flash AES_first NONE vs STRONG; Lite INDIRECT vs STRONG).
- Overload and quota interruptions only delayed or re-ran calls; answers were recorded per call, with no sign of a changed prompt.

## Data caveats
- Old-build Lite has one run; the `*_old` rows for Flash2.5, Flash3 and Flash3.5 were excluded.
- New AI Studio runs: 3.8 Flash and 3.6 Flash have one run each, IR only, no asm or combined; Lite has five runs. API temperature is the default (not 0.2) and thinking differs by model, so they are not like-for-like with the OpenRouter runs.
- 3.8 Flash was stitched from several launches and three keys; 3.6 Flash stripped-ir AES_first confusion was re-run once.
- I did not check old Lite prompt text beyond entry point and size, and the old runs used the old build's AES_real (Rcon bug).
