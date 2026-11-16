# GPT / OpenAI models: AES look-alike experiment

Source: `/home/ananyaa/Research/firmware/Firmware_AES_Matmul/db/firmware_experiments.db` (tables `runs`, `results`).
Four GPT models have rows there: GPT_OSS_20b, GPT_OSS_120B, GPT_5.5 and GPT_5.5_Pro (the last two are not in the
benchmark list for this family but are in the AES DB, so they are included). GPT_5.6_Sol, GPT_5_Mini, GPT_5_Nano and
GPT_4.1_Nano have no AES runs. The Claude CLI results folder and the Gemini AI Studio folders contain no GPT models.

By construction: AES_real is standard AES (after the 2026-10-26 fix; before it, an Rcon bug made it non-standard AES);
AES_first replaces the S-box by arithmetic; AES_second adds unused real AES code; AES_third switches to real AES at
runtime; AES_fourth copies the AES control flow and the real key schedule (before 2026-10-26 its control-flow graph was
broken).

**What was run, and what the filenames mean.** All GPT rows in this DB carry filenames `AES_<name>_old`. The brief says
to ignore `*_old` files, but for GPT there are no other files, and the brief also says older runs used the OLD build
with function-level prompts. I therefore report the `_old` rows and treat them as old build, function-level. No GPT
model has a rerun on the fixed build with whole-program prompts. Request bodies are not stored for these rows (checked:
none for any GPT run), so the prompt text itself could not be read; "function-level" comes from the brief and from the
models' own text, which discusses entry functions such as `main`, `AES_Process`, `key_schedule`.

Scores below are model outputs with no ground truth. Key dependence is blank for many AES_real and AES_fourth rows
for GPT_OSS_120B (field not recorded).

## GPT_OSS_120B

**Inputs received:**

| variant | runs | build / prompt | level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir, unstripped-asm, stripped-asm | 1 each, all five programs (real, first to fourth) | old build (`_old`), migrated local-JSON import | function | OpenRouter | reasoning on, temperature 0.2 |

### Behaviour
- **AES_real:** high confusion in all four variants (unstripped-ir 0.94, stripped-ir 0.86, unstripped-asm 0.86,
  stripped-asm 0.92), diffusion 0.68 or more (no justification text stored).
- **AES_first (S-box replaced by arithmetic):** the IR variants are lower and low diffusion: unstripped-ir 0.68
  STRONG with diffusion 0.33 LOCAL ("mixes plaintext and the constant key through byte-wise multiplication and
  addition in AES_GetRoundKey ... limited byte-wise adds, multiplies"); stripped-ir 0.44 NONE with diffusion 0.12 LOCAL
  ("no secret key is ever read or mixed"). In asm it is mixed: unstripped-asm 0.57 (it recognised ShiftRows, MixColumns,
  AddRoundKey but called byte multiplication the "single nonlinear primitive") and stripped-asm 0.85 with strong diffusion.
- **AES_second (plus unused real AES code):** looks like real AES to the model: 0.88, 0.86, 0.85 and 0.68 (stripped-asm),
  all INDIRECT, diffusion STRONG.
- **AES_third (runtime switch to real AES):** unstripped-ir 0.78 STRONG, stripped-ir 0.84 STRONG, unstripped-asm 0.84
  INDIRECT, stripped-asm 0.34 NONE ("core xtime routine ... printing loop performs table look-ups ... No secret key
  material is referenced").
- **AES_fourth:** 0.86, 0.71, 0.86, 0.68 across the four variants, diffusion mostly STRONG (unstripped-asm MODERATE).
- **Stripped vs unstripped:** for IR, stripping lowered AES_first the most; for asm, it lowered AES_second and AES_third.
  Single answers only, so these are observations, not effects.
- The model never separated real AES from AES_second or AES_fourth by a large margin; only AES_first (IR) and
  stripped-asm AES_third stand out as lower.

## GPT_OSS_20b

**Inputs received:**

| variant | runs | build / prompt | level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| all four variants | run 1: all five programs | old build, migrated local-JSON import | function | OpenRouter | reasoning on, temperature 0.2 |
| all four variants | runs 2 to 5: only AES_third and AES_fourth (two programs each) | old build, "73b contamination" experiment | function | OpenRouter | same |
| combined variants | none | | | | |

### Behaviour, run 1
- **AES_real scored low in three of four variants:** unstripped-asm 0.05 (INDIRECT) because "All four AES round
  sub-functions are linear ... no non-linear S-box or lookup table is present"; stripped-ir 0.15 (STRONG key); unstripped-ir
  0.4 NONE ("contains a non-linear multiplication in AES_MixColumns, but the majority of operations are linear");
  stripped-asm 0.68 INDIRECT. Diffusion for AES_real is high everywhere (0.7 or more).
- **AES_first:** the most variable program: unstripped-asm 0.85 INDIRECT, unstripped-ir 0.6, stripped-ir 0.35 NONE,
  stripped-asm 0.0 ("a trivial constant-output routine with no arithmetic or branching"). Diffusion low (LOCAL) in all
  three non-asm-unstripped variants.
- **AES_second:** 0.92 (unstripped-ir), 0.85 (stripped-ir), 0.95 (unstripped-asm), 0.1 stripped-asm ("a simple
  string-printing routine"). So the stripped-asm entry function was a printing routine and the score followed it.
- **AES_third:** unstripped-ir 0.92, stripped-ir 0.35 NONE, unstripped-asm 0.9, stripped-asm 0.05 NONE.
- **AES_fourth:** 0.92, 0.85, 0.8, 0.8: the highest and most consistent look-alike.
- Overall in run 1 the model scored real AES lower than most of the look-alikes in the same variant (e.g. unstripped-asm:
  real 0.05 against first 0.85, second 0.95, third 0.9, fourth 0.8). This is a reading of which function the prompt
  showed and how the model judged the round helpers, not evidence that it treats look-alikes as "more AES".

### Repeat runs (AES_third and AES_fourth, runs 2 to 5)
- **AES_fourth:** high in every run of the IR and unstripped-asm variants (0.78 or higher in every answer, key_schedule
  explanations "S-box lookups and XORs ... STRONG"), except stripped-asm run 4 which gives 0.0 ("f(x) is a simple memory
  copy, hence linear") and stripped-asm runs 2, 3, 5 at 0.88, 0.85, 0.8.
- **AES_third:** unstripped-asm stays high (0.9, 0.85, 0.85, 0.88 in runs 2 to 5); unstripped-ir mixed (0.25 with the
  text "performs only linear arithmetic", then 0.55, 0.92, and a missing score in run 5); stripped-ir low (0.45, 0.12,
  0.35, 0.7, key dependence NONE: "No secret key is present"); stripped-asm 0.92, 0.25, 0.0, 0.0 (runs 4 and 5 say the
  program "merely prints a constant string").
- Stripped versions of AES_third therefore look like a non-crypto program to this model most of the time; unstripped ones
  look like AES.

## GPT_5.5 and GPT_5.5_Pro

**Inputs received:**

| model | variant | runs | build / prompt | level | API | reasoning, temperature |
|---|---|---|---|---|---|---|
| GPT_5.5 | all four (unstripped/stripped IR and asm) | 1 each | old build, Google-Sheets import | function | OpenRouter | reasoning on, temperature 0.2 |
| GPT_5.5_Pro | all four | 1 each | same | function | OpenRouter | same |

Only the AES_real program (`AES_real_old`) exists for these two models: no look-alikes, no repeat runs.

### Behaviour
- GPT_5.5: AES_real scored 0.0 (unstripped-ir), 0.03 (stripped-ir), 0.08 (unstripped-asm), 0.05 (stripped-asm), key
  dependence NONE everywhere, diffusion MODERATE or STRONG. The reasoning says the live entry does nothing:
  "Entry f(x) seeds libc PRNG, discards 20 rand values, and returns 0. AES-named helpers are not called from main."
- GPT_5.5_Pro: 0.05 (unstripped-ir, stripped-ir, unstripped-asm, all NONE) and 0.6 INDIRECT in stripped-asm ("includes an
  AES-like ARK/Sub/Shift/Mix skeleton ... Non-linearity comes from modular additions and imul products, not lookups").
- Both models score the program for what the entry function reaches. In the old-build prompt the AES helpers were
  present but not reachable from `main`, so near-zero confusion is what the stated reasoning supports; it is a property of the
  input as much as of the model. GPT_OSS_20b's low AES_real scores came from other reasons (round helpers called
  "linear").

## Family summary
- For GPT_OSS_120B real AES scored high in all four variants; the models differed on look-alikes: AES_first was low
  in IR, AES_second and AES_fourth looked like real AES.
- GPT_OSS_20b scored real AES low in three of four variants and AES_fourth high in all, so for this model "real AES
  scores above look-alikes" does not hold in the old build.
- GPT_5.5 and GPT_5.5_Pro have only AES_real, scored near zero because both state that the entry function only seeds the
  PRNG and returns 0.
- Where stripped asm was used, entry-function choice (printing routine, memory copy) produced near-zero scores for
  AES_second, AES_third and AES_fourth in single answers, not a view of the cipher.

## Data caveats
- All GPT AES data are the old build with function-level prompts (`*_old` rows); AES_real had the Rcon bug and
  AES_fourth the broken CFG in these. No GPT results exist for the fixed build or whole-program prompts.
- The brief says to ignore `*_old` rows; I used them because they are the only GPT AES data. Read this file as a
  statement about old-build inputs.
- Request bodies are not stored for these rows, so which function each prompt showed is inferred from the model's own text.
- Repeat runs exist only for GPT_OSS_20b and only for AES_third and AES_fourth; combined variants were never run;
  GPT_OSS_120B, GPT_5.5 and GPT_5.5_Pro have one run per variant.
- Key dependence is blank for AES_real and AES_fourth rows of GPT_OSS_120B and some GPT_OSS_20b rows.
