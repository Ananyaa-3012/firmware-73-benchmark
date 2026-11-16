# Gemma models: run-to-run consistency

Runs available in the main benchmark (canonical DB run slots and results_long.csv): Gemma3_4B_Local and Gemma4_26B have five full runs per variant (plus a few extra partial runs numbered above 5, not used here); Gemma4_31B has one full run per variant and only a handful of backfill answers in runs 2 and 3. Gemma4_26B_Local has no results. The side experiments (joint-layers, multi-algo) contain Gemma3_4B_Local_Side only. tea and redpike2 are excluded.

## Gemma3_4B_Local

**Where the runs came from:**
- Run 1 was launched 2026-08-28 to 2026-09-01; runs 2 to 5 on 2026-09-07 (asm variants all on 09-07). Runs 2 to 5 of a variant all have the same median prompt size, so they used the same prompts; run 1 differs.
- unstripped-asm: run 1 median about 43 thousand input tokens, runs 2-5 about 6 thousand. combined-unstripped: run 1 about 72 thousand, runs 2-5 about 27 thousand. Other variants: run 1 slightly larger (stripped-asm about 6.3 thousand against 5.4 thousand; combined-stripped about 21 thousand against 19 thousand).
- unstripped-ir: run 1 and run 2 are about half gen0 (June pilot, no token counts stored); runs 3-5 are genB with a dozen genA programs. A few answers (two to five per run) in several variants were backfilled on 2026-10-07 to 10-09 with genC input from the local Ollama server (models.json says runs to 2026-09 used vLLM, later ones Ollama).
- API: local, no reasoning, temperature 0.2 in every run; no providers stored.

**What changed between runs:**
- The per-run mean confusion and diffusion are almost identical across the five runs of each variant (they differ in the second decimal), including run 1 despite its larger prompts. The overall level is stable.
- Individual answers are not stable. For most program-variant cells the five confusion scores differ little (the typical spread is a few hundredths), but key_dependence takes more than one label across the five runs in roughly a third of the cells (153 of 423). The label moves between NONE, INDIRECT and STRONG with no change of prompt in runs 2-5.
- Large flips occurred for small trivial programs. adler32, unstripped-asm: 0.0 NONE in run 1 (larger input, 5112 tokens), then 0.75, 0.75, 0.95, 0.75 on 1553-token inputs. adler32, unstripped-ir: 0.1, 0.7, 0.0, 0.0, 0.0 (runs 1 and 2 partly gen0 input). adler32, stripped-ir: 0.7, 0.0, 0.1, 0.0, 0.7, all genB, so pure model variability. firmware_bitxor_verse1, unstripped-ir: 0.2, 0.7, 0.7, 0.1, 0.0. nbody, combined-unstripped: 0.85, 0.85, 0.85, 0.2, 0.85 (the 0.2 is run 4, identical prompt size to runs 2, 3 and 5), also pure model variability. xor_cipher, stripped-ir: 0.1 then 0.7 four times.
- des, unstripped-ir: runs 1 and 2 scored 0.2 NONE (run 1 is the gen0 pilot input where the answer says the code "generate[s] and display[s] random numbers"); runs 3-5 scored 0.8 to 0.85 with a very large genB input (about 125 thousand tokens in run 4). This one coincides with a change of input.
- A few zero-confusion answers in every variant for tiny programs: a score of 0.0 is rare (at most one or two per run) in 4B.

**Side experiment (Ollama, Gemma3_4B_Local_Side):** 12 algorithms across all six variants. In the joint-layers experiment, asking for confusion and diffusion in one prompt gave lower diffusion than separate prompts, and the two scores of one answer moved closer together; confusion moved less. In multi-algo, putting other programs in the same prompt lowered both scores a little. I read these from the experiments' analysis files and did not recompute them.

## Gemma4_26B

**Where the runs came from:**
- API: OpenRouter, reasoning on, temperature 0.2; each run is spread over many providers (NextBit, DeepInfra, Parasail, Cloudflare, SiliconFlow, Novita, Venice, Google and others), and the share of each provider differs from run to run.
- Asm variants and stripped-ir/unstripped-ir: genA input (launches 2026-07-29 to 07-31), with a few programs later backfilled with genB (2026-08-18 to 09-09). Combined variants: genB (2026-08-14 to 08-27) with 4 to 13 answers backfilled with genC on 2026-09-30 to 10-01. unstripped-ir run 1 has 24 answers with no provider and token count stored, i.e. a different, older launch.
- The five runs of one variant normally have the same median prompt size, so prompts were the same. Exceptions: unstripped-ir run 1 (3.7 thousand median stored tokens, many zero) against 13.5 thousand in runs 2-5; combined-stripped run 5 (20 thousand against 25 thousand, because ten answers are genC).

**What changed between runs:**
- Per-run means are stable within a variant (differences in the second decimal) for combined, asm variants. In stripped-ir the mean confusion is 0.83 in run 1 and 0.84 to 0.86 afterwards. In unstripped-ir all five runs sit around 0.65 confusion, clearly lower than other variants, because of harness-only inputs (see below), and that is stable across runs.
- Inputs missing the kernel: in unstripped-ir the harness-wrapped programs (crc32, nettle-aes, md5sum, huffbench, primecount and others) score near zero in every run. A request body for crc32 in run 2 contains only a `verify_benchmark` comparing its argument to a constant (about 1.7 thousand tokens) and the answer says "benchmarking harness ... No non-linear mixing". Run 1 of crc32 had a larger input stored as zero tokens, scored 0.75 and said "complex iterative loop with data-dependent memory lookups". So the difference between run 1 and runs 2-5 coincides with a change in the input version, not model variability.
- Empty-input answers: qrduino, stripped-ir, run 1 scored 0.0/0.0 ("No LLVM IR was provided"); runs 2-5 scored 0.85 with about 51 thousand tokens.
- Genuine model variability on the same size prompts: zlib, stripped-asm: 0.85, 0.1, 0.15, 0.1, 0.0 (all genA, same prompt size); sglib-combined, stripped-asm: 0.0, 0.75, 0.15, 0.92, 0.92; hill_cipher, unstripped-asm: 0.1, 0.1, 0.0, 0.92, 0.88 (all genA, identical prompts of about 79 thousand tokens; the early runs call the SIMD code "linear matrix transformation modulo 26", the later ones cite pmuludq/pshufd complexity); huffbench, stripped-asm: 0.85, 0.1, 0.75, 0.88, 0.88. I did not check provider for these individual cases, so a provider effect is not ruled out.
- key_dependence takes more than one label across the five runs in a large share of cells (174 of 424) (the lead on keyless programs appears here: sha1 and crc32 flip between NONE and INDIRECT across runs).
- Zero diffusion answers occur in every run (a few in combined variants, about seven in stripped-asm and stripped-ir, about 18 in unstripped-ir).

## Gemma4_31B

One full run per variant only, so run-to-run consistency cannot be judged. Extra answers exist: combined-unstripped run 2 (4 programs), stripped-asm runs 2 and 3 (3 and 1), stripped-ir runs 2 and 3 (1 each), unstripped-asm runs 2 and 3 (12 and 3), unstripped-ir run 2 (8). They are backfills from other launches (some genA or genC input, dates from 2026-07-30 to 2026-09-25) and are too few to call a run. Example: the four combined-unstripped run-2 answers had mean confusion 0.61 against 0.67 in run 1, which is not interpretable with four answers.

## Gemma4_26B_Local
No results in any experiment; smoke calls did not finish on any format. Nothing to report.

## Family summary
- 4B: the level is very stable, individual labels are not; a third of cells have more than one key_dependence label, and trivial programs (adler32, xor_cipher, nbody) flip between near zero and high with identical prompts.
- 26B: large differences between runs mostly line up with changes of the input (harness-only genA inputs, an empty input, differing run 1), but real flips with identical prompts also occur (zlib, hill_cipher, sglib-combined).
- 31B has no repeated runs; statements about its consistency cannot be made.
- Provider changes within a run are common for 26B; I could not separate a provider effect from model variability.

## Data caveats
- Input generation per answer is inferred from timestamps; prompt size is a proxy for prompt version.
- Runs numbered above 5 for 4B and 26B are partial and not analysed here.
- 26B unstripped-ir run 1 has missing token counts for many answers.
- Extra answers in 31B runs 2 and 3 are backfills, not runs.
- Spread and label-flip counts were computed by me from results_long.csv on cells with at least four runs; they are descriptive.
