# Claude models: single-run behaviour

Models covered: Claude_Haiku_4.5, Claude_Sonnet_5, Claude_Opus_4.8, Claude_Opus_4.8_Fast, Claude_Opus_5, Claude_Opus_5_NoReasoning. Only run 1 of each model is used here. Haiku 4.5 and Sonnet 5 have a full 73-program run 1 in all six variants. The three Opus lines have partial coverage (details per model). The scores have no ground truth; "block cipher" etc. are class labels used as a proxy. `tea` and `redpike2` had broken prompts (the cipher code was folded away; the model saw only a `main` that prints constants) and are left out of every judgment below. Source: canonical DB `/scratch/ananyaa/db/firmware-73-benchmark/f73.db` (slot run 1), model settings from `configs/models.json`, raw answers read from the same DB.

Family pattern: every model puts block ciphers and most stream ciphers and hashes at high confusion and high diffusion, and puts checksums, arithmetic, sorting, DSP and similar code lower. All prompts are function-level (an entry function plus the bodies of the functions it calls), not whole-program. Key dependence is the least stable label: keyless hashes get NONE in IR but INDIRECT in assembly, and several real lightweight ciphers get NONE because their key is hard-coded.

## Claude_Haiku_4.5
**Inputs received (run 1):**

| variant | runs | input generation / prompt version | function- or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir, unstripped-asm, stripped-asm, combined-unstripped, combined-stripped | run 1 = one launch each (2026-09-01) | genB (clang-17 build) | function-level (entry + called functions) | OpenRouter, provider recorded as Amazon Bedrock | reasoning on, temperature 0.2 |

Run 1 covers almost every program in every variant; a handful of programs have no scored answer (for example nsichneu, pc4 and picojpeg in several variants).

### Behaviour by input variant
- **unstripped-ir / stripped-ir:** block ciphers sit high on both layers (confusion mostly 0.7 to 0.9, key dependence mostly INDIRECT with some STRONG). Stream ciphers and hashes are also high (chacha20 0.85, salsa20 0.88, whirlpool 0.94). Checksums and non-crypto code are low (crc32 0.24, cubic 0.42), with key dependence NONE on almost all of them. Stripping symbols changed little in IR.
- **unstripped-asm / stripped-asm:** block ciphers get key dependence INDIRECT on essentially all programs (STRONG almost never appears), and are a bit lower on confusion than in IR. Keyless programs drift towards INDIRECT or WEAK more often than in IR. Several programs where the algorithm sits in a callee are scored on the wrapper only (see anomalies).
- **combined-unstripped / combined-stripped:** looks like the IR runs for key dependence (INDIRECT and STRONG mix on ciphers). The two layers can disagree within one program because the model sometimes describes a different function for each layer (sha1 below).

### Interesting / anomalous observations
- **sha1, unstripped-asm, run 1:** the genB input exposed only the hex-printing helper, and the model scored it as such: "Sha1Digest_toStr is pure UTF-8 hex encoding ... zero diffusion", confusion 0.07, diffusion 0.08. This is a data artefact, not model reasoning about SHA-1.
- **sha1, combined-unstripped, run 1:** confusion layer describes real SHA-1 ("80-round iterative hash", 0.82) while the diffusion layer of the same program says "binary-to-hex encoding utility ... zero diffusion" and scores 0.05. The two layers saw or picked different functions.
- **RC4 (firmware_rc4_encrypt_verse1):** high confusion (0.78 to 0.89) but diffusion collapses in IR and asm (stripped-ir 0.0 "each output byte depends solely on one input byte"), while the combined variants give 0.74 and 0.78. The model reads RC4 as a keystream XOR.
- **zlib and nettle-sha256 share one input in genB:** in every variant the request for `zlib` is byte-identical to the one for `nettle-sha256`, so the model analysed the SHA-256 code for `zlib` ("SHA256 is a keyless hash", unstripped-asm). This is an input-mapping artefact in the genB inputs.
- **RC2, RC5 and RC6 share one input in genB:** all three requests are identical (an RC5 implementation). They are therefore not independent observations of three ciphers.
- **Lightweight ciphers with hard-coded key:** simon128_128 and speck96_96 get key dependence NONE in unstripped-ir and stripped-ir, INDIRECT in assembly.
- **aha-mont64 (not a cipher):** labelled STRONG key dependence in unstripped-ir ("repeated modular multiplication").

## Claude_Sonnet_5
**Inputs received (run 1):**

| variant | runs | input generation / prompt version | function- or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| all six variants | run 1 = one launch each (2026-09-03) | genB | function-level | OpenRouter; almost all answers from Claude Platform on AWS, a few from Amazon Bedrock | reasoning on, temperature 0.2 |

Run 1 is complete or nearly complete (at most a program or two missing, e.g. wikisort in two variants).

### Behaviour by input variant
- **unstripped-ir / stripped-ir:** block ciphers high on both layers (confusion about 0.85, key dependence mainly STRONG, some INDIRECT). Stream ciphers equally high (chacha20 0.88, salsa20 0.87, grain 0.88, hc256 0.9). Hashes and compression high too (nettle-sha256 0.88, whirlpool 0.87, but zlib is the SHA-256 code, see below), all with key dependence NONE. Checksums and numeric code low (crc32 0.35, cubic 0.35, nbody 0.12).
- **unstripped-asm / stripped-asm:** key dependence on ciphers becomes mostly INDIRECT; keyless hashes move from NONE to INDIRECT (md5sum, whirlpool). Confusion for stream ciphers stays high; diffusion collapses for programs whose core sits in a callee that was not shown (camellia 0.25, nettle-sha256 0.25, sha1 0.15, zlib 0.15).
- **combined:** very close to the IR runs; ciphers high, keyless hashes NONE. A few single-program dips (RC5 confusion 0.62, camellia diffusion 0.15, pc4 diffusion 0.55 in combined-unstripped).
- **Stripping:** moves a handful of single programs (sha1 unstripped-ir 0.85 vs stripped-ir 0.62) but does not change the overall picture.

### Interesting / anomalous observations
- **sha1, unstripped-asm and stripped-asm:** confusion 0.05 and 0.15. The model described "a byte-to-hex-ASCII converter ... no key material", the only code in its input. Same artefact as Haiku.
- **zlib = nettle-sha256 input (genB):** both programs received the same request in each variant and are scored similarly (IR confusion 0.9 and 0.88, diffusion 0.95 for both). The zlib answers are SHA-256 analyses.
- **RC2, RC5, RC6 share one input:** the RC2 answer says "f(x) implements RC5 key schedule ..."; the model never saw RC2 in genB.
- **simon128_128 and speck96_96, unstripped-ir:** key dependence NONE, confusion 0.62 and 0.6, with the reason "all inputs are hardcoded constants with no external/secret input ... despite high structural confusion". The same programs get STRONG in combined variants (speck96_96 0.8 STRONG).
- **RC4 diffusion:** unstripped-ir 0.28 ("user input only XORed bitwise per-position"), stripped-ir 0.78, so the same program swings between local and strong diffusion on the symbol strip alone.
- **aha-mont64:** STRONG key dependence in IR ("secret boolean flags in_m/in_b/in_a"), a keyless numeric benchmark.
- **crc32:** confusion 0.35 NONE in unstripped-ir ("table lookups are CRC-standard, not S-box confusion") but INDIRECT 0.62 and 0.72 in assembly.
- **tea and redpike2:** broken prompts in run 1 (confusion 0.05 to 0.15, diffusion 0.0); excluded.

## Claude_Opus_4.8
**Inputs received (run 1):**

| variant | runs | input generation / prompt version | function- or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 35 programs only (alphabetical from 3des to minver) | genA (lifted IR, June launch) | function-level | API not recorded in DB; settings not in `configs/models.json`; reasoning recorded as off, temperature not recorded | off / unrecorded |
| stripped-ir, unstripped-asm, stripped-asm | one program each (aes_one_round) | genA | function-level | not recorded | off / unrecorded |

No combined variants. Token counts were not recorded.

### Behaviour by input variant
- **unstripped-ir (35 programs):** the 14 block ciphers all get STRONG key dependence and confusion around 0.9. Other crypto (stream ciphers, hashes) is also high in most cases. Non-crypto programs low (cubic 0.12, crc32 0.45), key dependence NONE for nearly all of them.
- **other variants:** only aes_one_round; scores are high and similar across variants (confusion 0.85 to 0.94).

### Interesting / anomalous observations
- **aha-mont64:** NONE key dependence, confusion 0.78: "all inputs are compile-time constants ... pure benchmark kernel, not keyed", a different reading from Haiku and Sonnet, who call it key-dependent.
- **kn_cipher:** STRONG 0.85, as a block cipher ("GF(2^65) cubing").
- **Missing coverage:** programs after minver were not run, so present, serpent, sha1, simon128_128, speck96_96 and other ciphers have no Opus 4.8 answer.

## Claude_Opus_4.8_Fast
**Inputs received (run 1):** unstripped-ir only, 69 of 73 programs (wikisort, xor_cipher, xtea, zlib have no scored answer; whirlpool has confusion only). genA, function-level; API and temperature not recorded in the DB, reasoning recorded as off. No other variants.

### Behaviour by input variant
- **unstripped-ir:** block ciphers almost all STRONG with confusion around 0.9. simon128_128, speck96_96 and kn_cipher get STRONG (0.85), in contrast with Haiku and Sonnet, who give the first two NONE on genB inputs. Stream ciphers high (chacha20 0.92, salsa20 0.92). Non-crypto code low (cubic 0.18, crc32 0.45), keyless hashes NONE.

### Interesting / anomalous observations
- **tea (genA, unstripped-ir):** scored 0.85 STRONG ("TEA2 round function"). The genA tea input was not broken, unlike genB; still excluded from judgments per the project rule.
- **aha-mont64:** NONE 0.55; lower than Opus 4.8.
- **Comparison with other models is confounded:** this model saw genA inputs; the Sonnet and Haiku runs saw genB.

## Claude_Opus_5
**Inputs received (run 1):**

| variant | runs | input generation | function-level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 33 programs with answers, about 20 have both layers (alphabetical from 3des to serpent plus a few later) | genB | function-level | OpenRouter; provider recorded as none for most rows, a few as Claude Platform on AWS | on, 0.2 |
| stripped-ir | about 7 programs | genB | function-level | same | on, 0.2 |
| combined-unstripped, combined-stripped | 4 programs each (sha1, sm4, tea, firmware_bitxor_verse1) | genB | function-level | same | on, 0.2 |
| stripped-asm | 1 program (sm4) | genB | function-level | same | on, 0.2 |
| unstripped-asm | none scored | | | | |

Many unstripped-ir requests have a confusion answer but no diffusion answer (RC2, RC5, RC6, firmware_rc4_encrypt_verse1, prince, picojpeg, hc256 and others have no diffusion score).

### Behaviour by input variant
- **unstripped-ir:** block ciphers the most extreme of the family: confusion 0.9 to 0.95 and diffusion 0.9 to 0.96 for almost all (3des, des, serpent, present, gost2). Stream ciphers close behind (chacha20 0.94, salsa20 0.93, rabbit 0.9). Low scores for simple code (firmware_bitxor_verse1 0.03, cubic 0.14), mid for picojpeg (0.46) and sglib-combined (0.34).
- **stripped-ir / combined / asm:** only a handful of programs, all in line with the unstripped-ir answers (sm4 0.93 to 0.95, sha1 0.82 to 0.86 NONE). Too few programs to say what stripping or assembly does.

### Interesting / anomalous observations
- **RC2 / RC5 / RC6:** one shared genB input; the RC2 answer says "complete inlined RC5-32/12/8". Not independent observations.
- **tea (combined, stripped-ir) and redpike2 (unstripped-ir):** broken prompts, confusion 0.12 to 0.15, diffusion near 0; excluded.
- **No-diffusion rows:** the missing diffusion answers are a data gap, not a model refusal; I did not check the cause.

## Claude_Opus_5_NoReasoning
**Inputs received (run 1):** same model as Opus 5 with reasoning switched off (OpenRouter, temperature 0.2, genB, function-level). Only 10 scored requests exist: sha1, sm4 and tea in combined-unstripped and combined-stripped, sm4 in stripped-asm, and sha1, sm4, tea in stripped-ir (sha1 confusion only).

### Behaviour
- Scores match the reasoning Opus 5 on the same programs almost exactly: sm4 0.9 to 0.95 confusion and 0.97 diffusion, sha1 0.85 NONE, tea (broken prompt) 0.12 to 0.16. With so few programs no effect of the reasoning switch can be claimed.

## Family summary
- Across Haiku 4.5, Sonnet 5 and the three Opus lines, block ciphers are scored high on confusion and diffusion, stream ciphers nearly as high, checksums and numeric code low. The Opus 5 answers sit highest on ciphers (0.9 and above for almost all).
- In assembly the ciphers shift from STRONG to INDIRECT key dependence, and keyless hashes drift from NONE to INDIRECT.
- Diffusion collapses (local) whenever the core algorithm is in a callee that was not shown or when the model reads the visible code as a keystream XOR (RC4, camellia asm, sha1 asm).
- Real lightweight ciphers with a hard-coded key (simon128_128, speck96_96) get NONE from Haiku and Sonnet on genB IR; the genA Opus runs give STRONG, but that is confounded with the input generation.
- Several genB inputs are wrong or duplicated (zlib = nettle-sha256, RC2 = RC5 = RC6), so the model's answers for these reflect the input, not the program name.

## Data caveats
- Opus 4.8, Opus 4.8 Fast, Opus 5 and Opus 5 NoReasoning have partial run 1 only; coverage differs by program, so model-to-model comparison on the same programs is limited.
- Opus 4.8 and Opus 4.8 Fast are not in `configs/models.json`; their API, temperature and provider are not recorded and token counts are zero.
- Opus 4.8 lines use genA, the others genB; Haiku and Sonnet runs 2 onwards are described in the run_consistency report.
- tea and redpike2 broken in genB (and genC for Opus 5 variants); excluded.
- Rows in the DB without a run slot (extra repeats, empty answers) were ignored.
- I did not read the full prompts for every program; input duplication was found by comparing request hashes.
