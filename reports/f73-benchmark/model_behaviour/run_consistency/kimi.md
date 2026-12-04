# Kimi models: run-to-run consistency

Only Kimi_K2.7_Code has repeated runs. Kimi_K2.6 and Kimi_K3 each have a single run per variant, so no consistency can be assessed for them. Scores have no ground truth; the question here is only whether repeated answers agree and why they differ.

## Kimi_K2.6
One run per variant (four variants, genA input, run 1). No repeats exist.

## Kimi_K3
One run per variant (six variants, genB input, run 1). The CSV has one or two stray run-2 rows in a few variants (single genC programs); not a run. No consistency can be assessed.

## Kimi_K2.7_Code

**Which runs exist and where each came from**

| variant | run 1 | runs 2 to 5 |
|---|---|---|
| unstripped-ir | 1 launch, genA | 4 runs, genC (RetDec) |
| stripped-ir | genA | genC |
| unstripped-asm | genA | genC |
| stripped-asm | genA | genC |
| combined-unstripped | genB (clang-17) | genC (run 6 is one extra program) |
| combined-stripped | genB | genC |

- Run 1 is one launch per variant (launches 413 to 416, 713, 714). Runs 2 to 5 were each stitched from about 72 separate one-program launches (dozens of launch ids per run), all genC. So "run 2 to 5" is a label for a slot, not a single launch.
- Run 1 was done in a different input generation from runs 2 to 5, and genC prompts are several times smaller for assembly and combined variants (for example 3des stripped-asm: about 30k tokens in run 1, 4.5k in runs 2 to 5). Run 1 is therefore not a repeat of runs 2 to 5; it is a different input.
- The 2026-10 genC runs 2 to 5 have identical prompt sizes per program inside a variant (within a token or two), so differences between runs 2 to 5 are model variability (or provider variability), not input changes.
- Settings are constant: OpenRouter, reasoning on, temperature 0.2, provider preference inceptron/int4. In practice the provider recorded per call is mostly Inceptron but also Ambient, Moonshot AI, Novita and about a dozen others (fallback routing). I did not split scores by provider, so provider effects are unchecked.
- A few runs have missing scores: diffusion is empty for some programs (for example crc32 and several in unstripped-asm and combined-stripped), and combined-unstripped runs 2 to 5 and unstripped-ir run 5 have 72 programs rather than 73.

### Run 1 versus runs 2 to 5 (input change)
These changes coincide with the input switch from genA/genB to genC.
- unstripped-ir: eleven programs scored 0.0 in run 1 (tiny harness prompts) got moderate or high scores in runs 2 to 5. md5sum 0.0 in run 1 against 0.82 to 0.88; nettle-sha256 0.0 against 0.88 to 0.93; picojpeg 0.0 against 0.45 to 0.66; qrduino 0.0 against 0.65 to 0.75.
- stripped-ir: sha1 0.88 in run 1 against 0.15 to 0.30 in runs 2 to 5; whirlpool 0.87 against 0.15 to 0.62. The genC prompts were small (about 9k and 12k tokens against 26k and 32k in run 1). Answers for runs 2 to 5 describe a hex encoder ("20-byte binary-to-hex encoder", sha1) and a nibble substitution (whirlpool), i.e. a helper function rather than the hash.
- stripped-asm: idea 0.85 in run 1 against 0.0 in all four later runs ("fixed byte-swap followed by a fixed word permutation"); clefia 0.95 against 0.25 to 0.0; aes_one_round 0.9 against 0.1 to 0.0 ("AES-like MixColumns" slice); sha1 0.6 against about 0.1.
- unstripped-asm: sha1 0.62 in run 1 against 0.0 in runs 2 to 5 on a 418-token prompt where main was "a pure control-flow stub (endbr64; jmp runTests)".
- combined (both): zlib 0.92 to 0.95 in run 1 (the genB input held SHA-256 code) against 0.0 to 0.15 in runs 2 to 5, where the model wrote "zlib decompression wrapper". Here the later runs are the better match to the program name, and the run 1 value reflects the wrong input.
- Hash class as a whole: in unstripped-ir the hash class jumped from low in run 1 to high in runs 2 to 5; in stripped-ir it fell from high to middling. Both directions track the prompt sizes above.

### Run-to-run changes within runs 2 to 5 (same input; genuine variability)
- Most block ciphers varied only in the second decimal (for example prince, sm4, camellia stayed near 0.9 on all runs).
- Cases of real flips with identical prompts: salsa20, unstripped-asm, diffusion 0.85, 0.8, 0.15, 0.1 across runs 2 to 5; a51 unstripped-asm diffusion 0.0, 0.0, 0.82, 0.55; whirlpool unstripped-asm run 5 diffusion 0.15 against 0.9 in the others; chacha20 unstripped-asm run 4 diffusion 0.0 against 0.85 in run 5 (some of these may come from parse gaps or short main-only answers, not checked); noekeon unstripped-asm confusion 0.2, 0.4, 0.7, 0.5; serpent stripped-asm confusion 0.78, 0.78, 0.5, 0.78.
- Systematic same-prompt behaviours that do not flip: cast128 unstripped-asm diffusion 0.0 in all four runs ("diffusion is delegated to unshown Cast128_encrypt/Init callees"); RC4 diffusion low in nearly every run; bitxor 0.0 in every run.
- key_dependence for block ciphers moves between STRONG and INDIRECT from run to run in IR variants (for example about 15 STRONG against 11 INDIRECT in stripped-ir); in assembly nearly all INDIRECT in every run. Keyless programs stay NONE in every run.
- Overall, the family-level ordering (block high, non-crypto low) is identical in every run.

## Family summary
- Only K2.7 can be judged; K2.6 and K3 have one run.
- Run 1 of K2.7 is a different input from runs 2 to 5, so most large run-1 versus later-run differences are input effects (tiny harness prompts, wrapper-only prompts, the SHA-256-in-zlib input), not model variability.
- Among runs 2 to 5, which share identical prompts, scores are stable for block ciphers and noticeably unstable for some diffusion scores in assembly.
- The direction of the input effect is not uniform: some programs went up in later runs, some down.

## Data caveats
- Run slots are stitched from many launches; I did not compare launch-level provider against scores.
- Missing diffusion values and 72-of-73 runs exist (listed above).
- Whether some same-prompt diffusion flips come from truncated answers was not checked.
