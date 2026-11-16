# DeepSeek models: single-run behaviour (run 1)

Two models, both via OpenRouter (reasoning on, temperature 0.2, from configs/models.json): DeepSeek_V4_Flash (`deepseek/deepseek-v4-flash`) and DeepSeek_V4_Pro (`deepseek/deepseek-v4-pro`). Both have all six variants, 73 programs each, in run 1. This file only describes run 1 (run slot 1 in f73.db and results_long.csv). tea and redpike2 had broken prompts and are excluded from every judgment below. There is no ground truth for the scores; class labels are only a proxy. Pattern for the family in run 1: block ciphers, hashes and stream ciphers (other than RC4) get very high confusion and diffusion; checksums and most numeric or data-structure code get low confusion; the two models differ mostly in how often a single answer collapses to 0.0 because the visible input was uninformative.

## DeepSeek_V4_Flash

**Inputs received (run 1):**

| variant | input generation | granularity | API / provider | notes |
|---|---|---|---|---|
| unstripped-ir | genA (two file launches, 2026-06-19 and 2026-06-22) | function-level (inferred) | openrouter; provider not recorded | no request body or token counts stored |
| stripped-ir | genA (file launch 2026-06-22) | function-level (inferred) | openrouter; provider not recorded | no request body stored |
| unstripped-asm | genA (file launch 2026-06-22) | function-level (inferred) | openrouter; provider not recorded | no request body stored |
| stripped-asm | genA (file launch 2026-06-22) | function-level (inferred) | openrouter; provider not recorded | no request body stored |
| combined-unstripped | genB (db run 567 and 578, 2026-08-14 / 08-20) | whole program, IR + assembly together (very large prompts) | openrouter; Parasail, DeepInfra and a few others | request bodies stored |
| combined-stripped | genB (db run 573, 2026-08-20) | whole program, IR + assembly together | openrouter; mostly Parasail | request bodies stored |

For the four non-combined variants, run 1 comes from imported result files, so I could not read the prompt. "Function-level" is inferred from the later runs of the same variant, which were function-level (a main function plus its called functions). For unstripped-ir the answers themselves show that run 1 saw the benchmark body (see anomalies). Reasoning on, temperature 0.2 for all.

### Behaviour by input variant

- **unstripped-ir.** Block ciphers all high (lowest was kn_cipher at 0.85, key_dependence NONE). Stream ciphers chacha20, salsa20, rabbit, hc256, dragon, grain all around 0.92 to 0.95; RC4 (firmware_rc4_encrypt_verse1) confusion 0.85 and diffusion 0.85 here. Hashes (sha1, whirlpool, md5sum, nettle-sha256) all high with key_dependence NONE. Non-crypto: crc32 scored 0.85 (it saw the table-mixing code), aha-mont64 0.95, qrduino 0.9, edn 0.85; checksum adler32 low at 0.1.
- **stripped-ir.** This is the weakest run 1. Nine crypto programs got confusion at or near 0: RC2, RC5, gost2, kn_cipher, noekeon, seed, simon128_128 (block ciphers), rabbit (stream) and autokey. The justifications show the model was looking at the wrong function (e.g. RC5: "a trivial initialization function", rabbit: "loads, comparisons, a call, a store, and a return"). Diffusion for rabbit was still 0.85 in the same run, so the two layers saw different things or the diffusion summary was written from memory of the cipher. Hashes high, crc32 0.75.
- **unstripped-asm.** Block ciphers high with the lowest being simon128_128 (0.55) and speck96_96 (0.7). All stream ciphers high except autokey (0.0). RC4 0.9 confusion, 0.85 diffusion. crc32 0.1 ("CRC32 is a linear function over GF(2)"), adler32 0.4. Key labels mostly INDIRECT for block ciphers (23 of 30) and STRONG for the rest. whirlpool was labelled INDIRECT (keyless hash).
- **stripped-asm.** Same overall shape. Exception: kn_cipher got confusion 0.0 with "The key is not used anywhere in the code". Key labels for 28 of 30 block ciphers were INDIRECT. sha1 and whirlpool were labelled INDIRECT key dependence (a keyless hash given a key label: "the key is expanded via the message schedule"). a51 dropped to 0.3. RC4 diffusion 0.0.
- **combined-unstripped (IR + assembly).** Everything high that should be: all 30 block ciphers at or above 0.85; stream ciphers high; RC4 diffusion 0.05. crc32 0.3, adler32 0.25. key_dependence for block ciphers spread across STRONG (most), NONE and INDIRECT; simon128_128 and kn_cipher got NONE, speck96_96 STRONG.
- **combined-stripped.** Nearly identical to combined-unstripped; no crypto program fell to 0. simon128_128, speck96_96 and kn_cipher all labelled NONE. dragon labelled NONE as well.
- **Stripping and switching representation.** In run 1, stripping symbols mattered mainly for the IR variant (wrong-function collapses, above). Assembly and combined variants gave roughly the same picture stripped or unstripped. Switching IR to assembly changed the key_dependence style: asm answers mostly say INDIRECT for every cipher and hash, IR and combined answers use NONE for hashes and STRONG for many block ciphers.

## DeepSeek_V4_Pro

**Inputs received (run 1):**

| variant | input generation | granularity | API / provider | notes |
|---|---|---|---|---|
| unstripped-ir | genB (db run 613, 2026-08-25); six programs from a June genA file launch | function-level, IR | openrouter; mostly StreamLake plus a few others | |
| stripped-ir | genB (db run 614) | function-level, IR | openrouter; five providers | |
| unstripped-asm | genB (db run 615) | whole assembly file, with debug directives and .loc/.cfi lines (crc32 prompt about 76k characters) | openrouter; 17 different providers | |
| stripped-asm | genB (db run 616) | whole assembly file, similar (about 18k characters for crc32) | openrouter; 14 providers | |
| combined-unstripped | genB (db run 617) | whole program (about 79k characters of input for crc32) | openrouter; four providers | |
| combined-stripped | genB (db run 618) | whole program (about 19k characters for crc32) | openrouter; seven providers | |

I read the stored request body for the crc32 and aes_one_round prompts to determine the input shape. Run 1 of the two assembly variants is a different (much larger) kind of prompt than runs 2-5; see the run_consistency report.

### Behaviour by input variant

- **unstripped-ir / stripped-ir.** All block ciphers high; lowest was simon128_128 (0.65) in unstripped, speck96_96 (0.5) in stripped. Stream ciphers mostly 0.8 or higher. RC4: confusion 0.72 (unstripped) and 0.85 (stripped), diffusion 0.0 in both. Hashes all high, except stripped-ir md5sum diffusion 0.08 ("Entry input only controls loop count and never enters data path"). Checksums low (crc32 about 0.1, adler32 near 0). Key labels for simon128_128, kn_cipher (unstripped) and simon128_128, speck96_96, kn_cipher (stripped) mostly NONE.
- **unstripped-asm.** Block ciphers a bit lower than elsewhere (speck96_96 0.4, xtea 0.55, present 0.65). Two stream-cipher collapses: salsa20 0.2 and RC4 0.0 (confusion and diffusion both 0.0), autokey 0.0, rabbit 0.55. crc32 0.0 with diffusion 1.0. zlib and qrduino scored high, minver 0.6.
- **stripped-asm.** Block ciphers: xtea 0.45, noekeon 0.5, simon128_128 0.65. chacha20 0.7. RC4 confusion 0.9 here (diffusion 0.0). crc32 and adler32 0.0.
- **combined-unstripped / combined-stripped.** All crypto programs stayed high; no crypto program at or below 0.1 except autokey 0.1 and xor_cipher 0.2. crc32 0.1 (unstripped) and 0.0 (stripped). RC4 confusion 0.95 (unstripped) and 0.65 (stripped), diffusion 0.0 in both. whirlpool labelled INDIRECT in combined-unstripped; key labels for block ciphers split between STRONG and INDIRECT (a few NONE in combined-stripped).
- **Effect of stripping / representation.** Pro's run 1 is steadier than Flash's: fewer total collapses, but it gives lower confusion to some ARX or tiny ciphers (xtea, speck96_96) in the assembly variants. Combined variants were the most uniform.

## Interesting / anomalous observations (run 1)

- **Flash, stripped-ir, RC5:** confusion 0.0, diffusion 0.0, "f(x) is a trivial initialization function with no non-linear operations". Same pattern for RC2, noekeon ("static initializer ... checks a flag and returns a pointer"), seed, gost2. Data-pipeline artefact: the supplied function was a compiler-generated stub (descriptions of a flag check and `__cxa_finalize`), not the cipher. Not a judgment of the cipher.
- **Flash, stripped-ir, rabbit:** confusion 0.0 ("loads, comparisons, a call, a store, and a return") but diffusion 0.85 ("multi-stage XOR/shuffle/rotate cascade"). Two layers saw different inputs or hallucinated the structure.
- **Flash, stripped-asm, kn_cipher:** 0.0 confusion with "XOR, bit shifts, and constant multiplication (which is linear over GF(2))" and key labelled NONE.
- **Flash, unstripped-ir, crc32:** 0.85 confusion ("deterministic LCG seeded with 0 ... iterative table-driven mixing") while the same model on unstripped-asm said "CRC32 is a linear function over GF(2)" and gave 0.1. The IR run described the benchmark's LCG data generator, not the CRC alone.
- **Flash, RC4 (firmware_rc4_encrypt_verse1):** confusion 0.84 to 0.95 but diffusion near 0 in four variants (both stripped variants and both combined) ("Input bits only XORed with fixed keystream"); unstripped-ir and unstripped-asm gave diffusion 0.85 instead.
- **Pro, unstripped-asm, RC4:** confusion 0.0 and diffusion 0.0 ("fixed keystream derived from a constant key ... overall function affine"). The reasoning is about the function f(x) with the input only XORed, and is consistent across layers.
- **Pro, unstripped-asm, salsa20:** confusion 0.2 despite "ARX operations ... introduces non-linearity" and diffusion 0.95; the score contradicts the model's own text.
- **Pro, stripped-ir, md5sum:** confusion 0.95 but diffusion 0.08 because the benchmark hashes fixed public data and the input only controls a loop count.
- **Keyless programs given key labels.** Flash labelled sha1 and whirlpool INDIRECT in stripped-asm ("the key is expanded via the message schedule"); Pro labelled whirlpool INDIRECT in combined-unstripped; aha-mont64 and zlib got INDIRECT in some asm variants. I did not search the answers for the "the message is the secret" wording specifically.
- **Real lightweight block ciphers labelled NONE.** simon128_128, speck96_96 and kn_cipher received NONE in several variants for both models (for example Flash combined-stripped: all three NONE; Pro stripped-ir: all three NONE).
- **Stream ciphers.** chacha20, salsa20, rabbit, hc256, dragon and grain score at the same level as block ciphers in nearly every variant for both models; RC4 is the exception (high confusion, low diffusion).

## Family summary

- Both DeepSeek models rate block ciphers, hashes and most stream ciphers as nearly maximal in confusion and diffusion, and checksums low; hash and cipher classes are hardly separated by the scores.
- RC4 is consistently "high confusion, low diffusion" in run 1, with explicit reasoning that the input is only XORed with a fixed keystream.
- Most single-answer collapses to 0.0 trace to the supplied input (stub function, missing body), not the model's view of the cipher; this matters most for Flash stripped-ir.
- Key-dependence labels are unstable: tiny ciphers often get NONE, hashes sometimes get INDIRECT.
- Pro run 1 for the assembly variants saw whole-file assembly with debug directives; Flash run 1 for IR and assembly came from earlier imported files with unknown prompts.

## Data caveats

- Flash run 1 for the four IR and assembly variants has no request bodies, token counts or provider names in f73.db, so input shape is inferred, not read.
- Pro unstripped-ir run 1 mixes six programs from a June genA launch with 67 from a genB launch (genA six programs: file launch, no body).
- tea and redpike2 excluded. Prompt shapes were checked for crc32 (and aes_one_round in Pro asm) only; I did not diff prompts for all 73 programs.
- No DeepSeek rows in the side experiments (joint-layers, multi-algo, ollama); I searched them and found none.
