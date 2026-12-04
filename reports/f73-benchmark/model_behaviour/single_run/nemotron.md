# NVIDIA Nemotron models: single-run behaviour (run 1)

Four Nemotron models were benchmarked through OpenRouter: Nano 9B, Nano 30B, Super 120B and Ultra 550B. Nano 9B has only a sliver of data (15 programs of one variant). The other three have all six input variants. This report uses run 1 of each model only. Scores have no ground truth, so everything below describes what the models said and how they separated programs, never whether they were right. tea and redpike2 had broken prompts (cipher code folded away) in later launches; they are noted but excluded from judgments. Overall pattern: Nano 30B gives nearly every program a high score. Ultra separates by program type. Super does the same, but its answers are often wrecked by input artefacts or sudden diffusion 0.0 answers.

Sources: results_long.csv, per-run JSONs, and the canonical f73.db (input generation, provider, stored request bodies). "Input generation" in the db is inferred from launch time ("most likely used"), so treat it as a label, not proof.

## NVIDIA_Nemotron_Nano_9B

Only run 1: 15 programs, unstripped-ir, from a file-based launch of June 2026 (generation genA, no provider recorded, request bodies not stored). A run 2 holds two more programs. No other variant exists. models.json has no entry for this model. The older AES db lists 9B runs, but they hold no results.

What it said: block ciphers 3des, RC2, RC5, RC6, a51, blowfish, camellia, aes_one_round got confusion 0.85 to 0.95 and diffusion STRONG. Non-ciphers adler32 and bzip2 also got 0.85 confusion and STRONG diffusion, with key_dependence NONE. crc32 was the one low answer: confusion 0.25, diffusion 0.72 MODERATE, and it only saw the `benchmark_body.isra.0` wrapper ("uses a linear congruential generator (LCG) with a global seed ... INDIRECT key dependence"). No stripped, assembly or combined data, so no comparison is possible. Too thin to characterise.

## NVIDIA_Nemotron_Nano_30B

**Inputs received (run 1):**

| variant | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temp |
|---|---|---|---|---|
| unstripped-ir | genA (18 programs, June file launch) + genB (55, launch run:626) | mixed, stitched | OpenRouter: Novita, Crusoe, Nebius, DeepInfra (none recorded for the 18 June ones) | on, 0.2 |
| stripped-ir | genB, launch run:627 | whole-program IR | same four providers | on, 0.2 |
| unstripped-asm | genB, launch run:628, very large prompts (median about 215k characters) | whole binary assembly | same | on, 0.2 |
| stripped-asm | genB, launch run:629 | stripped assembly | same | on, 0.2 |
| combined-unstripped | genB (a few genC), launch run:630, very large prompts (median about 263k characters) | IR plus assembly | same | on, 0.2 |
| combined-stripped | genB, launch run:631 | IR plus assembly | same | on, 0.2 |

models.json lists max_tokens 16000; the stored request bodies of run 1 mostly carry no max_tokens field, so I could not confirm what was applied.

### Behaviour by input variant
- **unstripped-ir:** block ciphers about 0.85 to 0.95 with diffusion STRONG. Stream ciphers equally high (chacha20 0.96, salsa20 0.95). Hashes and non-crypto code also high: sha1 0.96, md5sum 1.0, nbody 0.92, zlib 1.0, crc32 0.97. Programs that really lack nonlinearity are the exception (firmware_bitxor_verse1 0.1). Key dependence is mostly INDIRECT for ciphers and NONE for hashes.
- **stripped-ir:** same picture. A dip: speck96_96 got 0.35 and the label LINEAR ("affine-mixing loop over public constants"), while its unstripped-ir answer was 0.95. md5sum got confusion 0.96 but diffusion 0.0 ("constant stores, minimal diffusion"), a mismatch within one answer.
- **unstripped-asm:** a few wide swings. minver 0.55, speck96_96 0.75. firmware_bitxor_verse1 got confusion 0.92 and diffusion 0.0 ("conditionally set to the bitwise complement of the input, a non-linear operation"), whereas the IR variants rated it 0.1 to 0.3.
- **stripped-asm:** similar to the above, slightly lower for block ciphers.
- **combined-unstripped and combined-stripped:** very close to the IR variants; nothing further separates them.
- **Symbols and representation:** removing symbols or switching IR to assembly or combined moved Nano 30B's scores very little. Its answer to almost any non-trivial program is "non-linear, strong diffusion, about 0.9".

### Interesting / anomalous observations
- **Little separation between classes:** run 1 gives sha1 0.96, crc32 0.97, nbody 0.92, zlib 1.0 (unstripped-ir) next to chacha20 0.96. Only trivial xor/bit programs fall low. This is a model behaviour (a ceiling), not a data artefact.
- **Keyless programs labelled INDIRECT:** crc32 unstripped-ir INDIRECT ("key dependence is INDIRECT as the schedule is hidden behind data-dependent table access", seen in stripped-asm run 4 of the same program; run 1 carries the same label). It also labelled most non-block code INDIRECT, but gave NONE for sha1 and md5sum.
- **Lightweight block ciphers:** speck96_96 NONE in unstripped-ir run 1 and in later runs ("no secret key is referenced"), while simon128_128 got INDIRECT.
- **tea and redpike2:** in combined-stripped run 1 Nano 30B scored tea 0.92 / 0.96 ("64-round iterative mixing ... TEA-style round mixing"). The same variant's run 2 prompt only showed printing of constants (0.0 / 0.0). So run 1 saw the cipher code and later runs did not. Excluded from judgments.
- **Run 1 input size artefact:** in unstripped-asm and combined-unstripped, run 1 prompts were many times larger than all later ones (whole-binary assembly). Scores were still the same high pattern, so the size did not change the model's style.

## NVIDIA_Nemotron_Super_120B

**Inputs received (run 1):**

| variant | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temp |
|---|---|---|---|---|
| unstripped-ir | genA, mostly launch run:13 plus a few June file launches (some programs have a 5k-character prompt holding only a `benchmark_body` wrapper) | function-level style, old prompts | OpenRouter: DigitalOcean (none recorded for about a third, from file launches) | on, 0.2 |
| stripped-ir | genA, launch run:14 and others | old prompts | DigitalOcean | on, 0.2 |
| unstripped-asm | genA, launch run:15 and others | old prompts | DigitalOcean | on, 0.2 |
| stripped-asm | genA, launch run:44 and others | old prompts | DigitalOcean | on, 0.2 |
| combined-unstripped | genB, launch run:700 (and 884) | IR plus assembly | DeepInfra, DigitalOcean | on, 0.2 |
| combined-stripped | genB, launch run:699 (and 885) | IR plus assembly | DeepInfra, DigitalOcean | on, 0.2 |

models.json lists max_tokens 40000; run 1's stored requests for the genA variants carry no max_tokens (run 5 does, see the consistency report).

### Behaviour by input variant
- **unstripped-ir:** block ciphers mostly about 0.85 with diffusion STRONG; stream ciphers high (chacha20 0.92, salsa20 0.85). But the non-block class collapses: crc32 0.1, md5sum 0.0, nbody 0.05, minver 0.2, zlib 0.25. Those prompts only contain a short wrapper, so this is mainly an input effect (see below). sha1 (0.85) and whirlpool (0.9) were scored normally.
- **stripped-ir:** the worst variant for diffusion. Many answers gave diffusion 0.0 for programs a reader would call heavy mixing, including 3des, RC2, RC5, aes_one_round, chacha20, sha1 and md5sum (about half of all 73 programs got diffusion 0.0 in run 1). Reason given: the chosen function was a wrapper ("Return value is time stamp difference, independent of input data" for 3des; "Output constant; no input affects return value" for chacha20). Confusion for these same answers stayed high (3des 0.88, chacha20 0.8), so the two scores disagree inside one answer.
- **unstripped-asm and stripped-asm:** less severe. Block ciphers 0.8 to 0.9 with diffusion high; non-crypto programs mixed (nbody 0.85 in one variant, 0.1 in another).
- **combined variants:** the best for this model; md5sum 0.86 / 0.9, sha1 0.85, chacha20 0.9 to 0.92 with diffusion 0.95 to 1.0. A few failures remain (tea, redpike2, camellia, kn_cipher got diffusion 0.0 in combined-stripped).
- **IR to assembly to combined:** for Super, switching from IR to assembly or combined fixed many 0.0 diffusion answers in run 1; this coincides with the later launches carrying a fuller prompt (genB), so it is not clean evidence about the representation.

### Interesting / anomalous observations
- **Wrapper-only prompt (data artefact):** md5sum unstripped-ir run 1 scored confusion 0.0 / diffusion 0.15: "The overall computation consists only of truncation, equality test, and zero-extension". The run 1 prompt for this program was 8k characters (only `benchmark_body.constprop.0`); the run 5 prompt for the same program was 31k characters and got 0.9 with "MD5 compression function". crc32 unstripped-ir run 1 likewise: "truncation and an equality test against a constant" (0.1 / 0.0), the same in all five runs.
- **Same pattern in stripped-ir (artefact):** chacha20 run 1 "Output constant". Prompts held a wrapper function, not the cipher body.
- **tea and redpike2:** combined-stripped run 1 both 0.0 / 0.0 ("only printing constant strings"). Broken prompts, excluded.
- **Mismatch inside one answer:** salsa20 stripped-ir run 1 confusion 0.78 with an empty key_dependence label; empty or misspelt labels ("INDERECT") appear in this model's output.

## NVIDIA_Nemotron_Ultra_550B

**Inputs received (run 1):**

| variant | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temp |
|---|---|---|---|---|
| unstripped-ir | genA (24 programs, June file launch) + genB (launch run:667) | stitched | OpenRouter: BaseTen, Venice, DeepInfra, (none for the June ones) | on, 0.2 |
| stripped-ir | genB, launch run:652 (one program from a July aes_one_round launch) | whole-program | BaseTen, Together, Venice, DeepInfra | on, 0.2 |
| unstripped-asm | genB, launch run:653, very large prompts (median about 164k characters) | whole binary assembly | same | on, 0.2 |
| stripped-asm | genB, launch run:654 | stripped assembly | same | on, 0.2 |
| combined-unstripped | genB, launch run:655, large prompts (median about 213k characters) | IR plus assembly | same | on, 0.2 |
| combined-stripped | genB, launch run:656 | IR plus assembly | same | on, 0.2 |

models.json lists no max_tokens for Ultra; none of the stored bodies carries one.

### Behaviour by input variant
- **unstripped-ir and stripped-ir:** the clearest class pattern in the family. Block ciphers about 0.83 with diffusion about 0.85; stream ciphers high (chacha20 0.92, salsa20 0.92); hashes high in IR (sha1 0.88, md5sum 0.85, whirlpool 0.92); other code low for confusion (nbody 0.25, minver 0.25, crc32 0.5 unstripped, 0.15 stripped, firmware_bitxor_verse1 0.05) yet often with high diffusion (nbody 0.85, minver 0.85).
- **unstripped-asm and stripped-asm:** lower confusion for block ciphers (simon128_128 0.25 unstripped-asm, 0.35 stripped-asm, versus 0.75 in IR; kn_cipher 0.35 stripped-asm; speck96_96 0.45 and 0.4). Diffusion stayed high (0.92). Hashes: sha1 fell to 0.1 / 0.1 and 0.1 / 0.0 in assembly because the picked function was a hex-encoding helper ("public hex encoding of SHA-1 digest"), a data-selection artefact.
- **combined-unstripped and combined-stripped:** back to the IR pattern (simon128_128 0.85 and 0.95; sha1 0.85 and 0.87). Adding IR to assembly restored the high block-cipher scores.
- **Symbols:** stripping changed little for IR and combined; in assembly stripped looked similar to unstripped.

### Interesting / anomalous observations
- **Wrapper function (artefact):** salsa20 unstripped-asm run 1 0.05 / 0.0: "Wrapper function contains only linear operations (register moves, branch, memset). Non-linearity is delegated to callee ECRYPT_encrypt_bytes".
- **RC4:** firmware_rc4_encrypt_verse1 run 1 got diffusion 0.55 and 0.65 in IR, 0.0 in asm ("User input XORed with fixed keystream; no inter-bit mixing" in a later run), matching the known "high confusion, low diffusion" lead for RC4 only in some variants.
- **crc32 diffusion varies with variant:** 0.85 unstripped-ir, 0.05 stripped-ir run 1 ("Input only controls loop count"), with the confusion score low in both.
- **Lightweight ciphers:** simon128_128, speck96_96 and kn_cipher key_dependence NONE in several run 1 variants.
- **tea and redpike2:** 0.05 / 0.0 in all variants (prompt did not contain the cipher). Excluded.

## Family summary
- Nano 30B scores nearly everything high; it hardly separates ciphers from hashes, checksums or maths code.
- Ultra separates program types; block and stream ciphers and hashes high, numerical and bit-twiddling code low; assembly lowers its confusion for lightweight block ciphers.
- Super's run 1 is dominated by input artefacts: wrapper-only prompts in the older genA variants give confusion and diffusion near 0 for algorithms like md5sum and chacha20.
- Several answers have confusion high and diffusion 0.0 together, which signals the model describing a wrapper rather than the algorithm.
- Nano 9B is too thin to judge.

## Data caveats
- Input generation is inferred from launch time; run 1 is stitched from several launches (file launches of June, then later db launches), so run 1 of unstripped-ir and others is not one uniform prompt.
- Run 1 prompts of Nano 30B and Ultra for unstripped-asm and combined-unstripped are many times bigger than later runs.
- Super run 1 genA prompts often contain only a wrapper function.
- tea and redpike2 are excluded from judgments.
- Nano 9B: 15 programs, unstripped-ir only; request bodies not stored.
- Stored request bodies mostly lack max_tokens, so configured limits could not be checked per call.
