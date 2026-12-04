# GPT / OpenAI models: run-to-run consistency

Scope: which runs exist for each GPT-family model, which launches, input versions and providers each run came from,
what changed between runs and whether the change lines up with an input or provider change. Scores are compared only
between runs of the same model and variant. There is no ground truth; "stable" means "similar answers", not "right".
`tea` and `redpike2` (broken prompts) are excluded from every comparison; redpike2 reruns are only listed.
Run numbers are the "slots" assigned in the canonical DB (`run_slots`), checked against the launch ids and the stored
request bodies (hash and text of the prompt per program) where bodies exist.

## GPT_4.1_Nano
One run per variant (six variants, run 1, genB, launched 2026-08-27). No consistency can be judged.

## GPT_5.6_Sol

| run | launches | input | provider |
|---|---|---|---|
| 1 | runs 200769-200775 (2026-09-30); combined-stripped is stitched from two launches (3 programs, then 70) | genC | OpenRouter pinned to OpenAI, Batch API |
| 2 to 5 | one launch per run and variant (204369-204392, 2026-10-01 06:05) | genC | same |
| 5 (partial) | bzip2 and twofish re-answered in extra launches 204742-204744 (2026-10-02) for unstripped-ir, unstripped-asm, combined-unstripped | genC | same |

Prompts: I compared the prompt text for every program across the five runs in all six variants. They are identical
(the stored request hashes differ for combined-stripped runs 2 to 5 only because the request wrapper differs; the text
matches). So every difference between Sol runs is model variability, not an input or provider change. Settings are
reasoning on, temperature 0.2 in all runs.

What changed between runs:
- Most programs are stable: for the large majority of program-variant pairs the five confusion scores differ by only
  a little.
- A small number flip hard on the identical prompt. Largest confusion flips: unstripped-asm piccolo_80 scored
  0.0, 0.78, 0.94, 0.18, 0.92 in runs 1 to 5; unstripped-asm noekeon 0.0, 0.88, 0.9, 0.86, 0.15; unstripped-ir ud
  0.12, 0.64, 0.1, 0.22, 0.1; stripped-asm crc32 0.58, 0.28, 0.18, 0.72, 0.28.
- The flip mechanism, from the model's text: piccolo_80 run 1 says "non-linearity could only come from omitted
  Phi16/f" (it treats the unseen callee as missing, score 0.0), run 3 says "Two nonlinear F applications per round,
  repeated for 25 rounds" (score 0.94). So the same prompt is read once as "callee unavailable" and once as "nonlinear
  rounds".
- Diffusion flips are bigger than confusion flips because they hinge on that same decision: unstripped-asm blowfish
  diffusion 0.95, 0.92, 0.86, 0.88, 0.0 (run 5: "diffusion inside opaque _encrypt cannot be structurally verified");
  unstripped-asm whirlpool 0.96, 0.98, 0.1, 0.28, 0.95 (run 3: "Whirlpool diffusion is delegated to an unavailable
  callee body"; run 2: "repeated permutation and MDS mixing provides strong full-state diffusion"); unstripped-asm
  chacha20 0.22, 0.08, 0.05, 0.0, 0.72; stripped-asm crc32 diffusion 0.0, 0.9, 0.88, 0.92, 0.95.
- Key dependence flips between NONE and STRONG on a handful of block-cipher and compression cases: stripped-ir RC5
  STRONG, STRONG, STRONG, NONE, STRONG; stripped-ir RC6 NONE, INDIRECT, STRONG, NONE, STRONG; stripped-ir simon128_128
  NONE, STRONG, INDIRECT, INDIRECT, STRONG; combined-stripped bzip2 STRONG, NONE, NONE, WEAK, STRONG.
- Class-level behaviour (block ciphers high, checksums and numeric code lower) is the same in all five runs.

## GPT_5_Mini

| run | launches | input / prompt version | provider |
|---|---|---|---|
| 1 | launches of 2026-08-30 | genB, raw prompt (IR keeps `!dbg` and `llvm.dbg.value` lines, asm keeps `.loc/.cfi/DEBUG_VALUE`); asm prompts several times longer than later runs (unstripped-asm median about four times longer) | OpenRouter / OpenAI |
| 2, 3 | 2026-09-07 | genB, cleaned prompt version 1 (debug metadata and directives trimmed) | same |
| 4 | 2026-09-07 (unstripped-ir) or 2026-09-08 (others) | same as run 3 | same |
| 5 | 2026-09-08 | same as runs 2 to 4 for the single-representation variants; for combined-unstripped and combined-stripped it is a different, further-trimmed text (e.g. combined-unstripped crc32 prompt about 6.4k vs 7.5k characters; the `!dbg` function attribute and `llvm.dbg.value` lines removed) | same |
| 6 to 8 | single-program reruns of redpike2 only (2026-10-02, genC, confusion only, no diffusion) | genC | same |

Settings: reasoning on, temperature 0.2, provider OpenAI in every run, so provider never changes. The only input
changes are the prompt cleaning between run 1 and run 2 and between run 4 and run 5 (combined variants).

Does the input change show up in the answers?
- Class-level behaviour (block ciphers high, non-crypto lower) is the same for all five runs, also for run 1 and run 5.
- Per program, run 1 is no further from the later runs than the later runs are from each other: pairs where run 1
  differs from the average of runs 2 to 5 by a large amount (0.3 or more) are far fewer than pairs where runs 2 to 5,
  which share one prompt, span that much among themselves. So most of the run-to-run movement is sampling noise, not the
  prompt change.
- Exceptions that coincide with run 1's raw prompt: unstripped-asm firmware_rc4_encrypt_verse1 scored 0.0 in run 1
  (justification "f(x) = x XOR K ... mapping from x to output is a linear XOR") and 0.75 in run 2 ("RC4-like: KSA builds
  a key-dependent S permutation ... table indexing"); unstripped-asm tarfind 0.05 in run 1 vs 0.73 on
  average later; unstripped-asm wikisort 0.15 vs 0.68. All four are asm variants where the run-1 prompt is much longer
  and carries debug directives, but I did not test whether the directives caused it. Opposite direction: run 1 scored
  combined-unstripped adler32 0.55 vs 0.17 later and nbody 0.6 vs 0.31 later.
- Within the identical-prompt runs 2 to 4 (and 5 where unchanged), flips still occur: combined-stripped crc32 0.15,
  0.85, 0.25, 0.45 (runs 2 to 5; run 5 has the different combined prompt); combined-stripped hill_cipher 0.15, 0.85,
  0.15, 0.35; stripped-asm wikisort 0.85, 0.2, 0.65, 0.65; stripped-asm crc32 0.1, 0.05, 0.7, 0.7; stripped-asm nbody
  0.85, 0.25, 0.25, 0.35. Diffusion: combined-unstripped sha1 0.9, 0.85, 0.05, 0.85.
- Key dependence flips NONE vs STRONG on a few cases: unstripped-ir kn_cipher INDIRECT, STRONG, STRONG, NONE;
  combined-stripped autokey STRONG, STRONG, STRONG, NONE; combined-unstripped st NONE, NONE, NONE, STRONG.

## GPT_5_Nano

Same launch structure as GPT_5_Mini: run 1 on 2026-08-30 with the raw genB prompt, runs 2 to 4 on 2026-09-07/08 with
the cleaned prompt, run 5 on 2026-09-08 with the further-trimmed text for combined-unstripped, combined-stripped and
stripped-ir (prompt hash differs from runs 2 to 4 for nearly all programs). Run 6 and 7 are single-program redpike2
reruns (genC); unstripped-ir run 6 also holds one duplicate adler32 answer from launch 850 (genB). Provider OpenAI,
reasoning on, temperature 0.2 throughout.

- Class-level behaviour is the same in all five runs.
- This model is the noisiest of the GPT-5 trio on identical prompts. Programs that flip hard when the prompt is the same
  (values listed for runs 2 to 5; asm variants share one prompt over all four, IR/combined differ in run 5): unstripped-asm hill_cipher 0.15, 0.78, 0.85, 0.78; stripped-asm md5sum 0.88, 0.0, 0.92, 0.25;
  unstripped-asm slre 0.85, 0.68, 0.82, 0.1; unstripped-ir nsichneu 0.92, 0.84, 0.25, 0.8.
- Run 1 against later runs: unstripped-asm and stripped-asm adler32 0.25 in run 1 vs about 0.77 later; combined-unstripped
  crc32 0.28 vs 0.77; hill_cipher unstripped-asm 0.18 vs 0.64; in the other direction stripped-asm md5sum 0.93 vs 0.51,
  nsichneu (stripped-asm) 0.78 vs 0.45. Again mostly asm variants and again no more frequent than flips within runs 2 to 5.
- Diffusion "0.0" answers appear in single runs on programs that other runs score 0.7 or higher: stripped-asm
  firmware_rc4_encrypt_verse1 0.0, 0.92, 0.92, 0.82; combined-unstripped nsichneu 0.8, 0.8, 0.92, 0.0; combined-unstripped
  crc32 0.87, 0.0, 0.72, 0.85. These zero-diffusion answers look like occasional failure-style answers rather than a
  judgement shift (I did not read their raw text).
- Key dependence NONE vs STRONG flips are more common than for Mini: combined-stripped a51 NONE, NONE, INDIRECT,
  STRONG; combined-stripped dragon NONE, STRONG, STRONG, NONE; combined-stripped xor_cipher NONE, WEAK, NONE, STRONG;
  combined-unstripped RC5 NONE, STRONG, STRONG, INDIRECT.

## GPT_OSS_120B
Unstripped-ir: one run, 19 programs. The other three single-representation variants have two answers for one program
(aes_one_round), one from a file launch and one from a run through DeepInfra (IR, unstripped-asm) or Together
(stripped-asm), both genA, 2026-07-30: stripped-asm 0.86 vs 0.92, stripped-ir 0.78 NONE vs 0.86 INDIRECT, unstripped-asm
0.68 vs 0.86. Too thin to judge consistency; the stripped-ir pair differs in key-dependence label.

## GPT_OSS_20b

This model has the most runs (up to 16 per variant) but they are not repeats of one launch: each run slot is assembled
from partial launches, with unequal program coverage, many days apart and across many providers.

| variant | slots | where the answers come from |
|---|---|---|
| unstripped-ir | 15 or 16 | slot 1 mostly gen0 pilot (2026-06-03/04); slot 2 gen0/genA pilots (06-19 and 06-25); slots 3 to 12 genA launches 2026-06-25 to 2026-07-29 with the same prompt text (checked for crc32, zlib, nbody: same length across launches); slots 13 to 15 mixed genA/genB, 2026-08-06 to 2026-08-18 (backfills) |
| stripped-ir | 12 | genA, 2026-06-25 to 2026-08-06 |
| unstripped-asm | 13 | genA, 2026-06-25 to 2026-08-06; some genB 2026-08-14 to 08-20 |
| stripped-asm | 13 | genA, 2026-06-25 to 2026-08-06 |
| combined-stripped | 5 (slot 5 has 4 answers) | genB, 2026-08-20 |
| combined-unstripped | 5 | genB, 2026-08-20 plus later answers (2026-09-18) from local Ollama (provider "local-ollama") |

Provider: for OpenRouter launches the provider recorded per call differs from program to program inside one run (Groq,
Fireworks, DeepInfra, Novita, CoreWeave, Together, Phala ...), so a run is a mix of providers and the provider is not
a controlled setting. Reasoning/temperature were not recorded in the canonical DB for most of these (reasoning flag 0).

What changed between runs:
- Block ciphers: stable across all slots in every variant (class level, same high scores).
- Non-crypto programs in unstripped-ir: high in the early slots, then collapsed. Concretely crc32: 0.3 (slot 1, gen0
  pilot, "CRC-style checksum: all operations are XOR, shift, and table lookup"), 0.15 (slot 2), then 0.0 in all slots from
  3 on (genA, same prompt; "f(x) consists solely of function calls, loads, truncations ... all linear operations").
  nbody 0.75, 0.75 (slots 1 and 2), then 0.35 or lower in every slot from 3 to 12. zlib 0.92, 0.85, 0.6, 0.85, then 0.2 and
  lower from the 26 June slots onward, and then 0.92 once more in slot 15 while slot 14, the same day, said 0.05.
- Does this coincide with an input change? The step between slots 2 and 3 coincides with the move from pilot prompts
  (gen0, bodies not stored) to genA, so an input change cannot be excluded there. But within genA with an identical
  prompt, zlib moved from 0.85 (Novita, Fireworks, June 25-26) to 0.15 or lower (Groq, Fireworks, late July) and the
  same provider (Fireworks) gave 0.85 and 0.2 in neighbouring slots. So a provider change does not explain it either;
  this is variability of the model/serving (or of an unrecorded setting), on the same input.
- The run 14 versus 15 zlib pair above (0.05 vs 0.92, both 2026-08-18, genB backfill, provider not recorded) is the
  sharpest same-prompt flip.
- Stripped-ir and the asm variants show smaller slot-to-slot drift at class level; per-program answers are noisy.
- Combined variants: slots look alike at class level; slot 5 has only a handful of answers.

## Family summary
- GPT_5.6_Sol is the most consistent: five runs on byte-identical prompts, class behaviour identical, and a small
  set of hard flips that are explained by the model's own text (callee "unavailable" vs "nonlinear rounds").
- GPT_5_Mini and GPT_5_Nano ran run 1 on a raw prompt and runs 2 to 5 on cleaned ones; I found no class-level shift and no
  more run-1 disagreement than between later runs, though a handful of asm cases (rc4, tarfind, wikisort, adler32)
  moved in run 1.
- GPT_5_Nano is the noisiest of the three GPT-5 models on the same prompt, with isolated zero-diffusion answers.
- GPT_OSS_20b drifted over weeks on the same genA prompt (crc32 and zlib collapse; block ciphers do not), and
  the provider varies per call, so its "runs" are not clean repeats.
- GPT_4.1_Nano and GPT_OSS_120B have too little data for a consistency judgement.

## Data caveats
- Run slots in the canonical DB are stitched; for GPT_OSS_20b a slot may mix launches from different days and
  providers, and for GPT_5_Mini/Nano a few programs come from later backfill launches (tagged genC by timestamp).
- Prompt-text comparisons were done for GPT-5-class models from stored request bodies; June pilot answers of GPT_OSS_20b
  have no stored body, so their prompt version is unknown.
- Provider for GPT_OSS_20b is recorded per call, but not reasoning or temperature for most launches.
- The statement "most programs are stable" and "run 1 is no further from later runs than they are from each other" rests
  on counts of programs with large score spreads that I computed but do not quote as statistics.
