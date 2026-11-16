# Qwen models: run-to-run consistency report

Scope: which runs exist per model, which launches, input versions and providers they came from, and whether differences between runs follow those changes or look like model variability. tea and redpike2 are excluded (broken prompts). Scores have no ground truth, so only agreement between runs is discussed.

Method: for each Qwen run slot I decoded the stored API request bodies in the canonical DB (f73.db, api_bodies) and compared prompt text per program; I compared per-program scores between run 1 and the other runs in results_long.csv and read raw answers for the flip examples. Prompt version names "v1", "v2", "v3" are my labels.

## Qwen3.7_Flash

Runs: five per variant, six variants (all 73 programs each). Provider Alibaba (via OpenRouter) throughout, reasoning on, temperature 0.2 for every run.

| run | launch(es) | dates (UTC) | prompt version |
|---|---|---|---|
| 1 | concurrent-launch-2026-08-30 (runs 674 to 679) | 30 Aug | v1: original text, indentation, blank lines; unstripped-asm and combined-unstripped carry raw .loc/.cfi lines, DEBUG_VALUE and source file paths; unstripped IR carries debug metadata |
| 2 to 5 | Qwen_3.7_Flash_4Runs (runs 808 to 831) | 7 to 8 Sep | v2: whitespace and directives cleaned (assembly much shorter); IR keeps debug metadata in unstripped-ir and in the IR half of combined-unstripped; identical across runs 2 to 5 |

One program in combined-unstripped run 1 (pc4) is a later RetDec (genC) answer slotted into run 1; the rest of that run is genB.
Extra "run 6" rows exist only for redpike2 (excluded).

### What changed between runs
- Prompts are identical across runs 2 to 5 in every variant, so differences between those four are pure model sampling. They are not small: in every variant a good number of programs (typically mid-twenties out of 71) change key-dependence label at least once, and a similar number change diffusion level.
- Run 1 against the later runs: the average gap between run 1 and a later run is about the same as the gap between two later runs in IR and combined variants. In the two assembly variants run 1 sits a bit further from the later runs on confusion, and unstripped-asm run 1 has lower overall confusion than runs 2 to 5. That coincides with the v1 to v2 change (raw directives and source paths removed), but the effect is modest compared with the within-v2 spread, so I would not call it established.
- Largest flips: sha1 in combined-stripped (0.95 in runs 1, 2, 4, 5; 0.0 in run 3). Run 3's justification: "Assembly implements a deterministic byte-to-hex formatter ... Note: Provided IR describes SHA-1 compression", while the others write "analysis prioritizes IR". Same prompt, different choice between IR and assembly. crc32 in unstripped-ir: 0.85, 0.85, 0.85, 0.9, then 0.1 in run 5 ("matches the explicit NON-CONFUSION example for checksums"). adler32 in unstripped-asm: 0.1, 0.85, 0.0, 0.75, 0.1 (same assembly; reasoning alternates between "affine recurrence" and "multiplicative mixing ... strong avalanche"). cubic in unstripped-asm: 0.1, 0.85, 0.9, 0.1, 0.85. autokey, huffbench, sglib-combined, matmult-int, rsa, nsichneu also swing by 0.7 or more in some variant.
- Cipher-heavy programs (block ciphers, chacha20, salsa20, aes_one_round) are stable across all runs.

## Qwen3.7_Plus

Runs: five per variant, six variants. Provider Alibaba via OpenRouter, reasoning on, temperature 0.2 for every run. The five runs are NOT one input version:

| run | launch | dates (UTC) | prompt version |
|---|---|---|---|
| 1 | concurrent-launch-2026-08-30 (runs 692 to 697) | 30 to 31 Aug | v1 (raw directives, debug metadata, source paths in unstripped variants; stripped variants slightly longer than later) |
| 2 | experiment_20260908_102326 (runs 940 to 945) | 8 Sep | unstripped-ir (05:58) and stripped-ir (08:04): v2 (whitespace cleaned, IR debug metadata kept in unstripped-ir). Assembly variants and combined variants (launched later the same day): cleaned, and unstripped-ir debug metadata already gone in combined-unstripped |
| 3 to 5 | same experiment (runs 946 to 963) | 8 to 10 Sep | v3: IR also loses debug and tbaa/loop metadata (unstripped-ir has no debug info at all, stripped-ir loses !tbaa and !llvm.loop); assembly identical to run 2 |

Details I checked: stripped-asm, unstripped-asm and combined prompts are identical across runs 2 to 5; unstripped-ir and stripped-ir change between run 2 and run 3 (prompt size drops); unstripped-ir run 1 and run 2 still carry debug metadata, runs 3 to 5 do not. Flash runs 2 to 5 are v2 (debug kept), so Plus runs 3 to 5 saw less metadata than Flash did.

Run-slot oddities: in unstripped-ir, seven programs (3des, RC2, RC5, RC6, a51, adler32, aes_one_round) have "run 1" from a June 19 genA pilot (prompt body not stored), and their genB answers are shifted to runs 2 to 6; so for those seven the five slots are one pilot plus four genB runs of three prompt versions. Run 6 rows (seven programs plus redpike2) exist only because of this shift. A few answers have no recorded provider (a handful), not an input difference.

### What changed between runs
- Across the v1/v2/v3 transitions I see no systematic jump: the gap between run 1 and the others is about the same as the gap among runs 2 to 5 in almost every variant; the exceptions are unstripped-ir (run 1 slightly further from the rest) and unstripped-asm confusion. No visible step between run 2 and run 3 in the IR variants despite the v2 to v3 change, which is where the metadata was dropped.
- Plus is somewhat steadier than Flash: fewer programs change key-dependence label (high teens versus mid-twenties) and chacha20, xor_cipher, wikisort, adler32, hash cores are essentially fixed.
- Genuine variability examples: sha1 in combined-stripped scores confusion 0.9, 0.05, 0.85, 0.85, 0.85 and diffusion 0.0, 0.0, 1.0, 0.0, 0.0 on identical prompts for runs 2 to 5 (the IR-or-assembly choice again). `firmware_rc4_encrypt_verse1` in unstripped-asm: 0.9, 0.85, 0.9, 0.0, 0.6; run 4's reasoning: "reduces to x ^ C ... completely independent of the input x", others call it strongly non-linear because of the S-box. zlib in stripped-asm: 0.95 four times, then 0.1 in run 5 (diffusion 0.2). cubic in unstripped-asm falls steadily: 0.75, 0.85, 0.7, 0.2, 0.0. autokey in stripped-ir ranges 0.1 to 0.5.
- Because v1 differs from v2 mainly in directives and paths and v3 in IR metadata, and score gaps do not line up with the version boundaries, I read these swings as model sampling, not input effects. I cannot rule out small input effects.

## Qwen3.7_Max

One run per variant (launch experiment_20260902_161217, 2 Sep, runs 721 to 726, Alibaba, reasoning on, temperature 0.2, v1 prompts). In unstripped-ir eight programs have "run 1" from the June 19 pilot (genA) and their genB answers appear as run 2; every other "run 2" row is the redpike2 replacement (excluded). No repeat-run comparison is possible.

## Qwen3_Coder_480B

No full repeat. Unstripped-ir has one partial pilot run (45 programs, June 19, genA). In stripped-ir, unstripped-asm and stripped-asm only `aes_one_round` exists, twice per variant: slot 1 is a July 30 file import and slot 2 is a July 30 run on a different provider (stripped-asm Google then Venice; stripped-ir Google, first provider not recorded; unstripped-asm DeepInfra, first not recorded). Scores for the two aes_one_round runs agree closely in each variant (confusion 0.85 to 0.95, INDIRECT, diffusion 0.85 to 0.95); one unstripped-asm slot has no diffusion level. Differences in provider cannot be separated from sampling with one pair per variant.

## Qwen3_Next_80B

Same structure: unstripped-ir partial pilot (39 programs); `aes_one_round` twice in each other variant (providers Alibaba / DeepInfra, DeepInfra, DeepInfra / Google). The two runs agree: confusion 0.95, INDIRECT, diffusion 0.85 to 0.95, with a small diffusion difference in stripped-ir (0.85 versus 0.92). Nothing else to compare.

## Family summary
- Flash and Plus have five runs per variant; Max has one; Coder and Next have only a pilot plus a two-run AES program.
- Within identical prompts (Flash runs 2 to 5; Plus asm and combined runs 2 to 5) many non-cipher programs swing widely (sha1, crc32, adler32, cubic, zlib, rsa), so single answers on keyless code are unreliable for both models; ciphers are stable.
- Plus runs mix three prompt versions, but score gaps do not follow the version boundaries; the swings look like sampling.
- The most striking flips come from conflicting evidence in the prompt (sha1 IR versus hex-encoder assembly) where the model sometimes follows one source and sometimes the other.

## Data caveats
- Provider was Alibaba for all 3.7 runs, so no provider effect can be tested; Coder and Next providers vary but only for one program.
- Prompt versions are labelled by me from decoded request bodies; I did not check what the June pilot prompts contained.
- The unstripped-ir slot shift (seven programs for Plus, eight for Max) means "run k" is not a single launch there.
- Counts of "programs that change label" are approximate descriptions; I do not report statistics.
