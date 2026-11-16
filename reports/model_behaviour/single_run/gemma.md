# Gemma models: single-run behaviour (run 1)

Three main-benchmark models belong to this family: Gemma3_4B_Local (4B, served locally), Gemma4_26B (26B-A4B, OpenRouter) and Gemma4_31B (OpenRouter). All three have a run 1 for all six input variants (73 programs each; a handful of answers are missing, see caveats). Only run 1 is described here. Gemma4_26B_Local exists in the config and in both side-experiment registries, but it has no results anywhere (its smoke calls "not finished for any format"). Scores have no ground truth; class labels are only a proxy. tea and redpike2 had broken prompts and are excluded from every judgement below.

Overall pattern: the 4B model gives nearly the same high scores to everything. The two larger models separate block ciphers (high) from simple non-crypto code (low), and Gemma4_31B is the most extreme at this. A recurring artefact is that 20 programs expose only a thin "benchmark_body" harness as the analysed function, so a model that is shown no kernel code scores them as a trivial harness.

## Gemma3_4B_Local

**Inputs received (run 1):**

| variant | input generation of run 1 | whole program or function | API | reasoning, temperature |
|---|---|---|---|---|
| unstripped-ir | gen0 for 40 programs (June pilot, no token counts stored) and genB for 33 | main function plus callees, whole-program style prompt | local (vLLM until 2026-09, Ollama from 2026-10-07 per models.json) | none, 0.2 |
| stripped-ir | genB | same | local | none, 0.2 |
| unstripped-asm | genB, but much larger prompts than later runs (median about 43 thousand input tokens against about 6 thousand in runs 2-5) | same | local | none, 0.2 |
| stripped-asm | genB | same | local | none, 0.2 |
| combined-unstripped | genB, larger prompts than runs 2-5 (median about 72 thousand against about 27 thousand tokens) | same | local | none, 0.2 |
| combined-stripped | genB | same | local | none, 0.2 |

Generation labels come from run timestamps in the canonical DB ("input files most likely used"), not from the prompt itself. I did not open every request body for this model.

### Behaviour by input variant
- All variants: block ciphers, stream ciphers, hashes and non-crypto code all receive confusion and diffusion scores in the same narrow high band. The block-cipher mean is only slightly above the non-crypto mean in every variant, and the gap is smallest with combined and stripped-asm prompts. Diffusion is almost flat (about three quarters for every class).
- key_dependence is almost always INDIRECT for every class (it is the label for most answers on sha1, md5sum, crc32, aha-mont64, speck96_96); STRONG shows up for a minority, NONE is nearly absent. So the label carries little information for this model: simon128_128, speck96_96 and kn_cipher get INDIRECT or STRONG, never NONE in the main data, but so do sha1 and crc32.
- unstripped-ir and stripped-ir: block ciphers a little higher than other code; stream ciphers about as high as block ciphers.
- asm variants: all classes score a bit lower than IR, non-crypto lowest; stripping symbols made almost no difference.
- combined variants: highest scores of all and the smallest class gap.
- Switching IR to assembly lowered confusion slightly; switching to combined raised it. I did not see any change in how the 4B model justified scores, which are generic ("iterative mixing", "table lookup and XOR").

### Interesting / anomalous observations
- adler32, unstripped-asm, run 1: scored confusion 0.0, key_dependence NONE ("a single, straightforward modular operation"). The same program in runs 2-5 on a much smaller prompt scored 0.75 to 0.95 ("repeated modular multiplications and shifts"). Run 1 saw a larger input here (5112 against 1553 input tokens), so this is a data-version difference, not necessarily model noise.
- des, unstripped-ir, run 1: scored 0.2, NONE; the answer text says "the code's primary function is to generate and display random numbers" (`rand()` and `printf`). This is a gen0 pilot input that does not contain the cipher; later runs saw a genB input of about 125 thousand tokens and scored des 0.85 STRONG. Pipeline artefact, not a statement about DES.
- firmware_bitxor_verse1, stripped-asm, run 1: scored 0.6 INDIRECT on "the XOR operation", with `printf` called "the primary diffusion points". The program is a trivial arithmetic program; the model's reasoning is vague rather than wrong in an identifiable way.
- md5sum and nettle-aes in run 1/2 are recognised by name ("implements AES encryption", "MD5 call itself"), and the confusion score follows the recognised name rather than any structure.

## Gemma4_26B

**Inputs received (run 1):**

| variant | input generation | whole program or function | API / providers | reasoning, temperature |
|---|---|---|---|---|
| unstripped-ir | genA (July lifted IR) | whole program, but 20 programs only expose the benchmark_body harness; many prompts are small | OpenRouter, many providers per run (Parasail, DeepInfra, Venice, NextBit, Cloudflare and others; 24 answers have no provider stored) | on, 0.2 |
| stripped-ir | genA (one program genB) | same | OpenRouter, many providers | on, 0.2 |
| unstripped-asm | genA | same | OpenRouter, many providers | on, 0.2 |
| stripped-asm | genA | same | OpenRouter, many providers | on, 0.2 |
| combined-unstripped | genB (four programs genC) | same | OpenRouter, many providers | on, 0.2 |
| combined-stripped | genB | same | OpenRouter, many providers | on, 0.2 |

Provider and generation are per answer, so one "run" mixes providers (NextBit, DeepInfra, SiliconFlow, Cloudflare, Parasail, Novita, Venice, Google and others appear for the same variant).

### Behaviour by input variant
- Block ciphers score high in every variant (confusion and diffusion mostly 0.85 to 0.98); e.g. blowfish, noekeon, RC2, aes_one_round are almost always judged STRONG diffusion.
- Stream ciphers score high but lower than block ciphers: chacha20 about 0.95, rabbit and hc256 about 0.94, salsa20 about 0.9 over all runs. The one lowest case is xor_cipher, which is very low (confusion near 0.2, diffusion near 0.1, level NONE or LOCAL): the model treats it as a plain XOR.
- Hashes: sha1, whirlpool score as high as block ciphers (about 0.95) in IR and combined variants. md5sum and nettle-sha256 are lower in the unstripped-ir variant because of the harness-only artefact (below).
- Other code is clearly lower: nbody, cubic, tarfind, primecount, matmult-int, firmware_bitxor_verse1 (near zero) get low to middling scores; zlib has high confusion but low diffusion.
- unstripped-ir (run 1): the weakest variant for non-crypto and for 20 harness-wrapped programs, which score almost zero (see anomalies). The other five variants give these programs moderate to high scores.
- IR to asm to combined: block ciphers stay at the same high level. Non-crypto code is lowest with combined prompts and highest with unstripped-asm. Stripping symbols made little difference except in unstripped-ir.
- key_dependence: NONE is used for many hashes and non-crypto programs (sha1, md5sum, crc32, cubic, nbody), but INDIRECT is also common for them over all runs. So the earlier lead "labels keyless programs as key-dependent" holds in part: see anomalies for the exact quotes.

### Interesting / anomalous observations
- Harness-only inputs, unstripped-ir, run 1: for 20 programs the analysed function is `benchmark_body.constprop.0`. Run 1 scored these low on average, and e.g. nettle-aes, nettle-sha256, md5sum, picojpeg, qrduino got 0.0 with text such as "a standard equality check between two global memory buffers" and "ignores all input". The input contained only a constant-comparison wrapper, not the kernel. This is a pipeline artefact (callee body missing), not model weakness. Prompt sizes for these were under 3 thousand input tokens.
- qrduino, stripped-ir, run 1: confusion 0.0, diffusion 0.0, text "No LLVM IR was provided in the input section" (861 input tokens). The input was empty for this call. In runs 2 to 5 the input was about 51 thousand tokens and the score was 0.85. Artefact.
- sha1, stripped-ir, run 1: 0.95 INDIRECT, "relies on large global constant tables, characteristic of expanded key schedules". The program has no key; the model reads SHA constants as a key schedule.
- whirlpool, combined-stripped, run 1: 0.98 INDIRECT, "follows a block-cipher-like round structure".
- nbody, unstripped-asm, run 1: INDIRECT with "the 'key' (solar_bodies data) is indirectly used". The model invents a key out of data tables, matching the earlier lead.
- hill_cipher, unstripped-asm, run 1: confusion 0.1 ("the underlying mathematical operation is a linear matrix transformation modulo 26") although diffusion 0.9; in later runs the same SIMD code gets 0.9. The first run reasoned from the linear maths, the later ones from instruction complexity.
- crc32, stripped-asm, run 1: 0.68 confusion, 0.3 diffusion, while other variants score crc32 0.85 to 0.9; the text calls it "structural non-linearity through arithmetic-based index generation".

## Gemma4_31B

**Inputs received (run 1):**

| variant | input generation | whole program or function | API / providers | reasoning, temperature |
|---|---|---|---|---|
| unstripped-ir | genB (eight programs genA) | whole program with benchmark_body wrappers for 20 programs | OpenRouter (Chutes for most, DeepInfra, Crusoe, Parasail, CoreWeave) | on, 0.2 |
| stripped-ir | genB (one genA) | same | OpenRouter (Chutes, Parasail, DeepInfra, others) | on, 0.2 |
| unstripped-asm | genB (one genA) | same | OpenRouter (DeepInfra, CoreWeave, Friendli, ModelRun) | on, 0.2 |
| stripped-asm | genB (one genA) | same | OpenRouter (DeepInfra, Friendli, CoreWeave, ModelRun) | on, 0.2 |
| combined-unstripped | genB (70 of 73 programs have answers) | same | OpenRouter (DeepInfra mostly) | on, 0.2 |
| combined-stripped | genB | same | OpenRouter (DeepInfra mostly) | on, 0.2 |

### Behaviour by input variant
- Block ciphers score high in all variants (about 0.85 to 0.9), a little lower in unstripped-asm.
- Stream ciphers and hashes: chacha20, salsa20, rabbit, hc256 are scored high (0.87 to 0.93); sha1, whirlpool, md5sum, nettle-sha256 get 0.9 or more confusion and the label NONE for key_dependence in nearly every case, so unlike Gemma4_26B this model separates hashes (keyless) from ciphers. Exception: nettle-aes is labelled STRONG or INDIRECT.
- Non-crypto code is scored very low (confusion about 0.3 on average): nbody 0.08, cubic 0.1, matmult-int 0.1, primecount 0.18, tarfind 0.1, xor_cipher 0.14, firmware_bitxor_verse1 0.02, always NONE. This is the sharpest block versus other separation in the family.
- zlib scored 0.93/1.0 (all variants). crc32 is middling (0.5 to 0.7).
- Stripping and switching to asm or combined changed little. Unstripped-asm gave the lowest block-cipher scores.
- Harness programs (20 of them) average about 0.4 in every variant, not close to zero as in Gemma4_26B unstripped-ir, because here genB inputs contain more code.
- Diffusion levels: STRONG for crypto and hashes; LOCAL or MODERATE for numeric code.

### Interesting / anomalous observations
- nettle-aes, stripped-ir, run 1: 0.95 STRONG, "implements AES-256 ... @key is explicitly loaded, expanded via a non-linear schedule" even with symbols stripped.
- sha1, combined-stripped, run 1: 0.9, NONE, "uses only public constants and input data". Contrasts with Gemma4_26B on the same program.
- simon128_128, stripped-asm, run 1: 0.7, INDIRECT, "consumes a pre-expanded key schedule generated by expand_simon_128_128". Over all runs this model gave NONE to simon128_128 in one of six answers and to speck96_96 in two of six.
- nbody, stripped-ir, run 1: 0.1, NONE, "no evidence of secret keys, S-boxes, or non-linear mixing", despite floating point square roots. For a purely structure-based definition this is a very low score.
- crc32, unstripped-ir, run 1: confusion 0.3 but diffusion 0.85; stripped-ir run 1: confusion 0.6, diffusion 0.0 ("all inputs ... are constants") with only about 1.5 thousand input tokens.

## Family summary
- The 4B model is nearly flat: all classes score in the same high band and key_dependence is almost always INDIRECT, so its scores say little about program type.
- Gemma4_26B and Gemma4_31B score block ciphers, stream ciphers and hashes high and plain numeric or data-structure code lower; 31B pushes this much further and also labels hashes keyless.
- Gemma4_26B often labels keyless programs INDIRECT by turning constants into a "key schedule" or data into a "key"; 31B does so rarely.
- A large part of the low scores for 26B unstripped-ir (run 1) come from inputs holding only a harness wrapper, not from model judgement.
- Models do recognise algorithms by name (AES, SHA-256, Whirlpool, Simon) and score by recognition, even stripped.

## Data caveats
- Gemma4_26B_Local has no results in any dataset (smoke calls not finished); it is not covered.
- Run 1 mixes input generations and providers within one variant (26B, 31B) and, for 4B unstripped-ir, mixes gen0 and genB; generations come from timestamps.
- Gemma4_31B combined-unstripped has 70 answers, 4B combined-unstripped 71, some others 72; missing answers were not filled.
- 20 programs only expose a benchmark_body harness; their scores partly reflect what code was visible.
- tea and redpike2 excluded.
- Class means here are over my own grouping of known_cipher_type (block, stream, hash and classical/encryption, the rest); I did not verify the figures against the project's plots.
