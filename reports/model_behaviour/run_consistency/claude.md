# Claude models: run-to-run consistency

Source: canonical DB `/scratch/ananyaa/db/firmware-73-benchmark/f73.db` (tables runs, results, run_slots; input generation per result, request hash per call). A model's "run k" is a slot, and slots can be stitched from several launches. No ground truth exists, so only agreement between runs is discussed. `tea` and `redpike2` (broken prompts in genB) are mentioned only where they change what a repeat run means.

## Claude_Haiku_4.5
**Which runs exist:**
- Run 1: full 73-program run in all six variants, launched 2026-09-01, input genB, provider Amazon Bedrock (OpenRouter), reasoning on, temperature 0.2.
- Runs 2, 3, 4: only 10 programs (aes_one_round, blowfish, chacha20, crc32, idea, matmult-int, present, sha1, speck96_96, zlib) in the four non-combined variants, launched 2026-10-24 (one backfill launch per program), input genC (RetDec), same provider and settings. A single redpike2 answer exists as run 2 in each variant (launched 2026-10-02, genC).
- Runs 2 to 4 are identical prompts: for each of the 40 program/variant pairs the request hash is the same in runs 2, 3 and 4. Run 1 prompts differ from runs 2 to 4 for every one of these programs (different hash, usually a different size).
- The combined variants have only run 1.

**What changed between run 1 and runs 2 to 4 (input change):** genB to genC. The input size changes a lot: for many programs the genC prompt is much smaller and holds fewer callee bodies (sha1 unstripped-asm 18182 input tokens in run 1 versus 528 in runs 2 to 4; zlib unstripped-asm 12564 versus 1746; blowfish unstripped-asm 25085 versus 3740). For zlib the genB input was actually the nettle-sha256 code (identical request to nettle-sha256), while genC zlib is a small wrapper around the library `compress` call; so run 1 versus later runs compares different programs for zlib.
- sha1 unstripped-asm: run 1 saw the hex helper (confusion 0.07); runs 2 to 4 saw only `main` (a stub that jumps to `runTests`) and scored 0.0 on both layers, saying "Analysis incomplete without runTests disassembly". Both are input artefacts, not model variability.
- sha1 stripped-ir: run 1 (genB) "SHA-1 combines 80 iterative rounds" at 0.82, runs 2 to 4 (genC) describe a "SIMD-optimized hex encoder", confusion 0.38, 0.55, 0.28. Input change.
- Block ciphers keep their general level between run 1 and later runs (blowfish, present, speck96_96, aes_one_round stay high), but stripped-asm confusion drops in runs 2 to 4 (aes_one_round 0.93 in run 1, then 0.7, 0.39, 0.85; blowfish 0.92 then 0.38, 0.66, 0.77).

**What changed between runs 2, 3, 4 (same prompt, same provider; genuine sampling variability):**
- Most pairs vary a little, but a minority swing widely. Biggest swings: zlib unstripped-asm confusion 0.68, 0.0, 0.65 ("DEFLATE combines LZ77 with Huffman" versus "zero non-linearity ... pure external library function calls"); matmult-int stripped-asm 0.38, 0.15, 0.68; sha1 stripped-asm 0.0, 0.18, 0.5 with diffusion 0.18, 0.72, 0.5; aes_one_round stripped-asm 0.7, 0.39, 0.85.
- aes_one_round stripped-asm run 3 versus run 4: the same MixColumns function is called "LINEAR ... all operations form linear equations over GF(2)" (confusion 0.39) in one run and "Galois field operations are inherently non-linear" (0.85) in the other.
- chacha20 unstripped-asm diffusion: run 2 says 0.75 STRONG, run 3 0.6 MODERATE, run 4 0.15 LOCAL ("XOR application layer, one plaintext bit affects exactly one output bit") on the same ChaCha20 text, with confusion 0.82 each time.
- Key dependence labels flip in a minority of cases (crc32 stripped-asm WEAK or INDIRECT across runs, speck96_96 unstripped-ir INDIRECT or STRONG). Programs with the shortest or least informative inputs (zlib, matmult-int, sha1, crc32) vary the most; chacha20 and present vary the least.
- Differences between runs 2 to 4 are not tied to provider (always Amazon Bedrock) or input.

## Claude_Sonnet_5
**Which runs exist:**
- Run 1: nearly complete in all six variants, launched 2026-09-03, genB, Claude Platform on AWS (a few rows via Amazon Bedrock), reasoning on, temperature 0.2.
- Run 2: only two programs, tea and redpike2, launched 2026-10-02, genC, Claude Platform on AWS. A second tea or redpike2 answer exists in each variant (some variants have only one of them).
- So no program other than tea and redpike2 has a repeat run.

**What changed (input change, not model variability):** run 1 for tea and redpike2 used the broken genB prompt (cipher code folded away); run 2 used the repaired genC prompt. Example tea unstripped-asm: run 1 confusion 0.08, diffusion 0.0 ("main() itself only moves precomputed 64-bit constants into printf"), 5904 input tokens; run 2 confusion 0.85 STRONG, diffusion 0.85 ("TEA/XTEA-style Feistel cipher"), 2525 tokens. Run 1 redpike2 gave 0.05 to 0.15 confusion in every variant; run 2 gave 0.78 to 0.88. The change is fully explained by the changed input; provider did not change.

## Claude_Opus_4.8
- Run 1: unstripped-ir, 35 programs (3des to minver), genA, launched 2026-06-19.
- aes_one_round has runs 1 and 2 in stripped-ir, unstripped-asm and stripped-asm, both launched 2026-07-30, genA, with identical input sizes in both runs (provider for run 2 recorded as Google or Anthropic; for run 1 not recorded).
- Between the two aes_one_round runs the scores barely move: stripped-ir confusion 0.94 then 0.93; unstripped-asm 0.86 then 0.85 (key dependence STRONG then INDIRECT); stripped-asm 0.85 then 0.85. The only label flip is the unstripped-asm key dependence. Run 2 appears with provider Google for two variants and Anthropic for one, with no visible score effect from the provider (only three pairs; too few to say more).

## Claude_Opus_4.8_Fast
One run only (run 1, unstripped-ir, 69 programs, genA, 2026-06-19). No repeat available.

## Claude_Opus_5
One run only (run 1, genB, 2026-09-08 and 2026-09-10; partial coverage: unstripped-ir plus a few programs in other variants). The launches use different provider values (none recorded, and Claude Platform on AWS for some rows), and some sm4 and sha1 pairs exist in both the none-provider and the Claude-Platform rows of combined-unstripped: sha1 confusion 0.85 versus 0.82, sm4 confusion 0.94 and 0.94, diffusion 0.98 versus 0.97; essentially the same under both providers (the pairs come from separate launches within slot 1; only these few rows exist).

## Claude_Opus_5_NoReasoning
One run only (run 1, genB, ten scored requests). The same few programs appear under two providers as for Opus 5 (sha1 0.85 versus 0.85, sm4 0.95 versus 0.95), giving the same answers.

## Family summary
- Only Haiku 4.5 has genuine repeats of the same prompt (runs 2 to 4, 10 programs, four variants). Those show real sampling variability for short or ambiguous inputs (zlib, matmult-int, sha1, crc32) and near-stability for ciphers with rich inputs (chacha20, present).
- The difference between Haiku run 1 and later runs is dominated by the genB to genC input change, which sometimes removed the algorithm code (sha1) or changed which program was analysed (zlib).
- Sonnet 5's run 2 exists only for tea and redpike2 and shows the effect of fixing a broken prompt, not run variability.
- The Opus models have no meaningful repeat data; Opus 4.8's three aes_one_round pairs are consistent.
- A swing in key dependence label or in diffusion on identical prompts is common within Haiku runs 2 to 4, so single-run labels on weak inputs are not stable.

## Data caveats
- Haiku runs 2 to 4 cover 10 programs only and no combined variant; they are not a full repeat.
- Slot assignment in the DB was done by a consolidation step; extra unslotted rows (superseded answers for the same program) exist for Haiku and Opus 5 and were ignored.
- Provider information is missing for many rows (None) and the Opus 4.8 lines have no API or temperature recorded, so provider effects cannot be separated from launch effects there.
- I did not compare confusion_raw_output text across all repeat pairs, only the cited examples and the scores.
