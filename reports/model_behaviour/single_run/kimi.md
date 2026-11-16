# Kimi models: single-run behaviour (run 1 of each model)

Three Kimi (Moonshot) models were run on the 73-program benchmark through OpenRouter-style routing. Kimi_K2.6 has one run in four variants (no combined). Kimi_K2.7_Code has run 1 in all six variants, plus four more runs that are covered in the consistency report. Kimi_K3 has one run in all six variants. This file only describes run 1. Scores have no ground truth, so everything below is about how the model separated programs and what it said, never about being right. tea and redpike2 had broken prompts (cipher code folded away) and are left out of every judgment.

Family pattern in run 1: all three give block ciphers high confusion and high diffusion, give checksums, sorting, DSP, maths and compression low confusion, and give keyless programs key_dependence NONE. Stream ciphers sit in the middle to high. How well a model does on a particular program is often decided by what the prompt actually contained, and the inputs differ between models (see each Inputs table).

## Kimi_K2.6

**Inputs received:**

| variant | runs | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 1 | genA (lifted IR) | whole-program | routed across several providers (Crusoe, Chutes, Decart, Moonshot AI in this variant) | DB records reasoning 0, temperature not recorded |
| stripped-ir | 1 | genA | whole-program | several providers (Cloudflare, Crusoe, Chutes, DeepInfra and others) | same |
| unstripped-asm | 1 | genA | whole-program | about nineteen providers | same |
| stripped-asm | 1 | genA | whole-program | about eighteen providers | same |

Not run: combined-unstripped, combined-stripped. Note: the DB stores model_id "kimi-k2" for this label (the AES database says moonshotai/kimi-k2.6, reasoning on, temperature 0.2). The settings actually used for the benchmark runs could not be confirmed. The models.json file has no Kimi_K2.6 entry.

### Behaviour by input variant
- unstripped-ir: block ciphers high on both layers (3des 0.93). Keyless non-crypto code low. Hashes split: md5sum and nettle-sha256 scored 0.0 on both layers because the prompt held only a tiny benchmark harness (about 1.5k and 2.3k input tokens, main_function benchmark_body.constprop.0), while sha1 (0.85) and whirlpool (0.89) had large prompts and scored high. Stream ciphers moderate; RC4 (firmware_rc4_encrypt_verse1) had confusion about 0.45 and diffusion about 0.12.
- stripped-ir: same block-cipher pattern, key_dependence mixed STRONG and INDIRECT. All four hashes scored high (md5sum 0.8, nettle-sha256 0.98), so the unstripped-ir zeros were a prompt effect, not stripping. Several non-crypto programs were scored higher than in unstripped-ir (a DSP program 0.85, sglib-combined 0.70).
- unstripped-asm and stripped-asm: block ciphers keep high diffusion with somewhat lower confusion, and key_dependence is mostly INDIRECT (keys appear only in pre-expanded round keys). Non-crypto code gets low confusion but a middling diffusion, so confusion and diffusion separate less cleanly than in IR. All hashes scored high.
- Stripping versus not: no consistent change that survives the prompt-size artefacts above. IR to assembly mainly shifted key_dependence toward INDIRECT.
- Keyless programs (sha1, crc32, cubic, nbody, aha-mont64) were labelled NONE; none was called key-dependent.

### Interesting / anomalous observations
- md5sum, unstripped-ir: "trivial memcmp of public global arrays with dead formal arguments" (nettle-sha256 answer). Pipeline artefact: callee body missing, score 0.0.
- firmware_bitxor_verse1 scored 0.0 on both layers, fitting its trivial structure.
- Real lightweight block ciphers: simon128_128 and speck96_96 were scored moderately high and labelled INDIRECT or STRONG, not NONE; kn_cipher mostly STRONG.

## Kimi_K2.7_Code

**Inputs received (run 1 only):**

| variant | runs | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 1 (launch run:413) | genA | whole-program | OpenRouter, provider order set to inceptron/int4 | reasoning on, 0.2 |
| stripped-ir | 1 (run:414 plus a file-recovered launch) | genA | whole-program | OpenRouter | same |
| unstripped-asm | 1 (run:415) | genA | whole-program | OpenRouter | same |
| stripped-asm | 1 (run:416) | genA | whole-program | OpenRouter | same |
| combined-unstripped | 1 (run:713) | genB (clang-17) | whole-program | OpenRouter | same |
| combined-stripped | 1 (run:714) | genB | whole-program | OpenRouter | same |

combined-unstripped run 1 has 69 programs scored in the slot table plus 4 filled by later genC launches; the CSV shows 73. stripped-ir run 1 has 73 from two launches.

### Behaviour by input variant
- unstripped-ir (genA): the clearest artefact in the family. Eleven programs had tiny prompts and were scored 0.0 or near 0.0 on both layers: aha-mont64, cubic, edn, md5sum, nettle-sha256, picojpeg, primecount, qrduino, st, statemate, tarfind (prompts between about 1.4k and 5k tokens, main_function benchmark_body.constprop.0). Example, md5sum: "Visible IR is a benchmark harness: no loops, S-boxes, rotations". nettle-sha256 was therefore scored 0.0 as a hash, while sha1 and whirlpool, which had large prompts, scored 0.88 and 0.90. Block ciphers were high (mostly STRONG), stream ciphers fairly high, RC4 high confusion and low diffusion.
- stripped-ir (genA): all hashes high (md5sum 0.85, nettle-sha256 0.90). Block ciphers split STRONG and INDIRECT about evenly. Non-crypto programs got higher confusion than in unstripped-ir (checksums, compression, data structures), partly because the empty-harness prompts disappear.
- unstripped-asm and stripped-asm (genA): block ciphers high confusion, key_dependence mostly INDIRECT. Non-crypto confusion low but diffusion middling to high (matmult-int 0.85, nbody 0.85 diffusion). Hashes high. nbody, unstripped-asm: confusion 1.0 ("full non-linearity score=1.0" for float sqrt/division), an outlier among keyless maths programs.
- combined-unstripped and combined-stripped (genB): block ciphers highest and almost all STRONG. Compression got higher confusion than in the single-layer variants (about 0.5 to 0.6 average). Stream ciphers high. RC4 again high confusion (0.88) and diffusion 0.15.
- IR to assembly to combined: the main systematic change is key_dependence moving from STRONG (IR, combined) to INDIRECT (assembly), and diffusion for non-crypto code rising in assembly. Stripping made little systematic difference in run 1 once the tiny-prompt cases are set aside.

### Interesting / anomalous observations
- zlib, combined-stripped and combined-unstripped (genB): scored 0.92 and 0.95 confusion with the reasoning "unkeyed SHA-256 on a fixed 56-byte message". The prompt really contains nettle SHA-256 code (checked in the stored request body: the string sha256_compress appears, deflate does not). This is a data artefact in the genB input for zlib, not a model error. In stripped-asm (genA) the same program was a zlib wrapper and scored 0.0 ("no bit-mixing operations").
- sha1 and md5sum are keyless and labelled NONE throughout.
- Whether run 1 labelled simon128_128, speck96_96 or kn_cipher NONE was not checked for K2.7.

## Kimi_K3

**Inputs received:**

| variant | runs | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 1 (run:910) | genB | whole-program | OpenRouter, many providers (Sail Research, Moonshot AI, Together, Phala and others) | reasoning on, 0.2 |
| stripped-ir | 1 (run:911) | genB | whole-program | same | same |
| unstripped-asm | 1 (run:912) | genB | whole-program | same | same |
| stripped-asm | 1 (run:913) | genB | whole-program | same | same |
| combined-unstripped | 1 (run:914) | genB | whole-program | same | same |
| combined-stripped | 1 (run:915) | genB | whole-program | same | same |

The CSV shows 1 to 2 extra rows for run 2 in a few variants (single genC programs); they are not a run and are ignored here.

### Behaviour by input variant
- IR variants (unstripped and stripped): block ciphers very high on both layers (mostly STRONG), all four hashes very high (md5sum 0.88 to 0.90, nettle-sha256 0.95), stream ciphers high (chacha20 0.93), non-crypto low. No tiny-prompt zeros, unlike the genA inputs of the other two models. RC4 confusion 0.86, diffusion 0.35.
- combined variants: essentially the same picture as IR, block ciphers STRONG in almost every case.
- Assembly variants: block ciphers somewhat lower confusion with key_dependence mostly INDIRECT; hashes lower than in IR (about 0.7 against 0.9); non-crypto confusion low, diffusion middling.
- Stripping: no visible systematic change.

### Interesting / anomalous observations
- zlib, all variants (genB): confusion 0.9 to 0.95 and key_dependence NONE, with the reasoning "full SHA-256 (Nettle) over a fixed public 56-byte message". Request body checked for unstripped-ir and stripped-asm: it contains nettle sha256 code. Artefact in the zlib input, not model behaviour; the model also correctly said "no secret key exists anywhere".
- serpent, stripped-asm and unstripped-asm: confusion 0.4 and 0.5, key_dependence NONE ("one Serpent SubBytes layer ... no key input exists"). The prompt held only a slice of the cipher (about 9k tokens against 14k to 64k elsewhere). In IR and combined it scored 0.95 with STRONG.
- camellia, unstripped-asm and stripped-asm: diffusion 0.1 and 0.22 ("data path is single-byte XOR masking ... real avalanche exists only inside opaque Camellia/Streebog calls"), while confusion stayed 0.9 and 0.75. The main function shown was a wrapper.
- tea scored 0.02 and redpike2 low: broken prompts, excluded.
- Light ciphers: across the six K3 variants, simon128_128 had one NONE and kn_cipher two NONE; speck96_96 had none.

## Family summary
- All three models rank block ciphers highest and keyless non-crypto code lowest, on every variant that exists.
- Large swings for individual programs come mostly from what the prompt contained (tiny harness prompts in genA unstripped-ir, wrapper-only assembly, zlib input that holds SHA-256), not from model reasoning; the models describe what they see.
- Assembly pushes key_dependence from STRONG to INDIRECT in all three, and raises diffusion for non-crypto code.
- Stream ciphers score high but below block ciphers; RC4 shows high confusion with low diffusion in K2.7 and K3.
- Kimi_K3 run 1 was the cleanest set of inputs (genB, no empty-harness zeros).

## Data caveats
- Kimi_K2.6 has no combined variants and its recorded settings are incomplete (reasoning 0, temperature missing, model_id kimi-k2).
- K2.7 run 1 mixes genA (single-layer variants) and genB (combined) inputs; run 1 of K3 is genB only; K2.6 is genA only. Cross-model comparisons therefore mix input generations.
- genB zlib contains SHA-256 code for both K2.7 and K3; I verified the stored request body for K3 (two variants) and K2.7 (combined-stripped).
- Provider per call varies widely; no provider-by-provider comparison was done.
