# Qwen models: single-run behaviour report

Scope: run 1 of each model, per input variant. Repeat-run and AES content are in the other two reports. Models: Qwen3.7_Flash, Qwen3.7_Max, Qwen3.7_Plus (full 73-program coverage in all six variants for run 1) and Qwen3_Coder_480B, Qwen3_Next_80B (only a partial June pilot in one variant). `tea` and `redpike2` had broken prompts (cipher code folded away); every Qwen model scores them 0.0 in every variant. They are excluded from all judgments below. There is no ground truth for the scores; class labels are only a proxy. The three 3.7 models behave alike: block ciphers score high, hashes score high on confusion with key dependence NONE, stream ciphers score high except RC4 and the XOR/autokey toys (low diffusion), and non-crypto code scores low. The two older models give uniformly high scores, including on non-crypto code.

Sources: results_long.csv, per-run JSONs, the canonical DB f73.db (request bodies in api_bodies), models.json.

## Qwen3.7_Flash

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | level | API / provider | reasoning, temp |
|---|---|---|---|---|---|
| unstripped-ir | 1 | genB (clang-17), launch 30 Aug; "v1" prompt: IR with debug metadata, original indentation | function-level (entry function plus called-function bodies) | OpenRouter, Alibaba | on, 0.2 |
| stripped-ir | 1 | genB, v1 | same | same | same |
| unstripped-asm | 1 | genB, v1: raw assembly with .loc/.cfi lines and source file paths | same | same | same |
| stripped-asm | 1 | genB, v1 | same | same | same |
| combined-unstripped | 1 | genB, v1 (72 programs); one program (pc4) came from a later RetDec (genC) launch | same | same | same |
| combined-stripped | 1 | genB, v1 | same | same | same |

Notes: "v1" is my label. It is the first prompt version (Aug 30 launch). Later runs used a cleaned version (see the consistency report). Only the call to the model is "function-level"; the prompt names an entry point (for example `benchmark_body`) and attaches called functions when there are any, otherwise "Called functions: None".

### Behaviour by input variant
- **unstripped-ir / stripped-ir.** Block ciphers score high on both layers (for example aes_one_round 0.95 / 0.92, nettle-aes 0.95 / 0.95), with key dependence INDIRECT for most; lightweight ciphers are also scored high (simon128_128 0.92, kn_cipher 0.85). Hashes (sha1, whirlpool, md5sum, nettle-sha256) get 0.95 on both layers and key dependence NONE. Stream ciphers chacha20, salsa20, rabbit, hc256, dragon and grain score between 0.9 and 0.95 on confusion, as high as the block ciphers, key dependence INDIRECT. Non-crypto code scores low on confusion (nbody 0.0, adler32 0.15, wikisort 0.0, cubic 0.1), with diffusion typically middling. Stripping symbols changed little for this model: the program-level scores in the two IR variants are close (speck96_96 even flips label to NONE in stripped-ir, 0.8).
- **unstripped-asm / stripped-asm.** Block ciphers: key dependence is INDIRECT for essentially all of them in run 1, never STRONG, and confusion stays high. Hashes move from NONE to INDIRECT (md5sum, nettle-sha256, whirlpool all INDIRECT) with the reason "absence of explicit key indicates table-driven/constant-based design". Several non-crypto programs also pick up INDIRECT in assembly (aha-mont64, rsa, minver in some runs), which does not happen in IR. sha1 collapses to about 0.0 on both layers in assembly (see anomalies). Confusion for non-crypto code is somewhat higher than in IR (for example cubic 0.92 in stripped-asm). Stripped versus unstripped assembly look alike.
- **combined-unstripped / combined-stripped.** Behaviour resembles IR rather than assembly: block ciphers get STRONG or INDIRECT, hashes NONE, sha1 is scored on the IR core again (0.95). Where the IR and assembly disagree the model says so in its reasoning (see sha1 below). Cipher-ness is read mostly from the IR part.

### Interesting / anomalous observations
- **RC4 (`firmware_rc4_encrypt_verse1`)**: high confusion everywhere (0.75 to 0.95) but diffusion swings with variant in run 1: 0.0 in stripped-ir and combined-unstripped, 0.15 in unstripped-asm, but 0.85 in unstripped-ir and 0.82 in stripped-asm. Typical reasoning when low: "keystream XOR ... no input diffusion".
- **sha1, unstripped-asm, run 1**: confusion 0.05, diffusion 0.0, reasoning "deterministic serialization map ... isolated input nibbles". This is a data artefact: the assembly prompt's entry function is `Sha1Digest_toStr`, a hex encoder, and the SHA-1 core is not in the prompt (Called functions: None). The model scored what it saw. In combined variants the model notes the mismatch ("Assembly is unrelated hex formatting") and scores the IR.
- **crc32 flips with variant in run 1**: 0.85 in unstripped-ir ("high non-linearity ... S-box-like behavior"), 0.1 in unstripped-asm ("polynomial division over GF(2) using only XOR and shifts"), 0.8 stripped-asm. The two readings of the same checksum give very different confusion.
- **adler32, aha-mont64, rsa, cubic** also change a lot between IR and assembly in run 1 (aha-mont64 0.25 in unstripped-ir, 0.75 to 0.92 elsewhere; rsa 0.15 in unstripped-ir versus 0.65 to 0.85 elsewhere; cubic 0.1 in most variants, 0.92 in stripped-asm).
- **XOR cipher and autokey**: `xor_cipher` is described as plain XOR and scored about 0.1 to 0.15 everywhere; key dependence labels range NONE, WEAK, STRONG across variants. `autokey` is scored anywhere from 0.1 to 0.65 depending on variant.
- **Side experiment (multi-algo, three programs in one prompt, Flash only, three variants)**: the side-experiment analysis reports lower average scores when three programs share a prompt than when scored alone, more so on diffusion, with no cross-referencing between programs. I only read the analysis summary, not the raw answers.

## Qwen3.7_Max

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | level | API / provider | reasoning, temp |
|---|---|---|---|---|---|
| unstripped-ir | 1 | genB v1 (launch 2 Sep) for 65 programs; 8 programs (3des, RC2, RC5, RC6, a51, adler32, aes_one_round, aha-mont64) are from a June 19 pilot on genA lifted IR (prompt body not stored, not checked) | function-level | OpenRouter, Alibaba | on, 0.2 |
| stripped-ir | 1 | genB v1 | same | same | same |
| unstripped-asm | 1 | genB v1 (raw directives, source paths) | same | same | same |
| stripped-asm | 1 | genB v1 | same | same | same |
| combined-unstripped | 1 | genB v1 | same | same | same |
| combined-stripped | 1 | genB v1 | same | same | same |

Max has exactly one run in each variant (the genB v1 prompt is byte-for-byte the same size as Flash/Plus run 1).

### Behaviour by input variant
- **IR variants.** Block ciphers 0.9 and above on confusion and 0.85 to 1.0 on diffusion; key dependence mostly STRONG for block ciphers in IR and combined, mostly INDIRECT in assembly. Hashes confusion 0.9 to 0.95, diffusion 1.0, key dependence NONE. Stream ciphers chacha20, salsa20, hc256, dragon about 0.95/0.95 to 1.0; grain 0.9. Non-crypto code is low: nbody 0.2 or less, adler32 0.1 to 0.2, wikisort near 0, cubic 0.1; diffusion for numeric code can still be moderate (cubic 0.65 to 1.0).
- **Assembly variants.** The same ordering holds, but confusion for hashes and for stream ciphers drops a little, and key dependence for block ciphers becomes INDIRECT instead of STRONG. sha1 is 0.0 / 0.0 to 0.1 in both assembly variants (same hex-encoder artefact as Flash).
- **Combined variants.** Closer to IR: sha1 returns to 0.9 on confusion but diffusion is 0.0 to 0.05 (the model sees the IR core but the diffusion answer follows the assembly hex encoder).
- Stripping symbols made little difference.

### Interesting / anomalous observations
- **kn_cipher** (a real lightweight block cipher): key dependence NONE in unstripped-ir and stripped-ir, confusion 0.65 and 0.5. Reasoning in unstripped-ir: "relies entirely on hardcoded constants with no secret or external inputs ... GF(2^65) cubing". The cipher is judged as keyless because the key is a constant in the main function. The same NONE label appears for simon128_128 (stripped-ir) and speck96_96 (both IR variants).
- **grain, unstripped-ir, run 1**: diffusion 0.25 (LOCAL), "Shift-register structure limits immediate diffusion", while other variants give 0.85 to 0.95.
- **RC4**: confusion 0.85 to 0.95 and diffusion 0.0 to 0.05 in every variant; the model consistently says the input is only XORed with a fixed keystream. This is the clearest Max pattern: stream cipher with high confusion and low diffusion.
- **crc32**: confusion 0.4 in unstripped-ir, 0.8 in stripped-ir, 0.1 in stripped-asm, with diffusion 0.95 in all six variants: the model keeps diffusion fixed while confusion swings.
- **hill_cipher**: 0.1 to 0.25 on confusion with key dependence STRONG in every variant (matrix times key text is seen as linear).

## Qwen3.7_Plus

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | level | API / provider | reasoning, temp |
|---|---|---|---|---|---|
| unstripped-ir | 1 | genB v1 (launch 30 Aug) for 66 programs; 7 programs (3des, RC2, RC5, RC6, a51, adler32, aes_one_round) are from a June 19 pilot on genA lifted IR (body not stored, not checked) | function-level | OpenRouter, Alibaba | on, 0.2 |
| stripped-ir | 1 | genB v1 | same | same | same |
| unstripped-asm | 1 | genB v1 (raw directives, source paths) | same | same | same |
| stripped-asm | 1 | genB v1 | same | same | same |
| combined-unstripped | 1 | genB v1 | same | same | same |
| combined-stripped | 1 | genB v1 | same | same | same |

Check requested for Plus: run 1 is the Aug 30 launch with the original prompt; runs 2 to 5 are a different launch (8 to 10 Sep) with cleaned prompts, and runs 3 to 5 differ again in IR (details in the consistency report). Run 1 is internally uniform apart from the June pilot rows noted above.

### Behaviour by input variant
- **IR variants.** Same family pattern: block ciphers high on both layers; aes_one_round 1.0 / 1.0, nettle-aes 0.95 to 1.0; chacha20 0.95 / 1.0; hashes 0.95 with NONE; non-crypto low (nbody 0.0 to 0.15, wikisort 0.1, adler32 0.1). Key dependence on block ciphers is mostly STRONG in IR. Plus is the model that labels the most lightweight ciphers NONE: simon128_128, speck96_96 and kn_cipher are all NONE in both IR variants. Confusion for those is also lower (simon128_128 0.45 in stripped-ir).
- **Assembly variants.** Block ciphers go to INDIRECT and slightly lower confusion; simon128_128 0.65 and 0.4; stream and hash confusion also lower than in IR. sha1 0.0 / 0.0 in both assembly variants (hex-encoder artefact), nettle-sha256 diffusion 0.0 in both assembly variants, which is a second prompt-related drop, not a verdict on SHA-256 (I did not inspect the nettle-sha256 assembly prompt).
- **Combined variants.** Closest to IR: block ciphers STRONG including simon128_128 and speck96_96 (0.9 to 0.95), which are NONE in IR alone. In combined, sha1 confusion 0.9 but diffusion 0.0 ("IR shows SHA-1 hashing, but assembly is hex encoding. No corroborated mixing exists").

### Interesting / anomalous observations
- **RC4**: diffusion 0.0 in all six variants of run 1, confusion 0.85 to 0.95, key dependence STRONG: "Stream cipher XOR provides no input diffusion".
- **rsa**: confusion 0.1 in unstripped-ir ("generates RSA keys ... primitive integer arithmetic") but 0.85 in stripped-ir and unstripped-asm; diffusion 0.3 stripped-ir versus 0.85 to 0.9 elsewhere. Large variant dependence from one answer each.
- **autokey and xor_cipher**: confusion 0.1 to 0.4 with key dependence STRONG; xor_cipher reasoning: "key (argv[1]) is explicitly and directly XORed with the input".
- **picojpeg, stripped-asm**: confusion 0.1 where other variants give about 0.75 to 0.85.
- **crc32**: 0.75 / 0.65 / 0.75 / 0.35 / 0.75 / 0.5 across the six variants.

## Qwen3_Coder_480B

**Inputs received:** one partial run only.

| variant | runs | input | level | API / provider | reasoning, temp |
|---|---|---|---|---|---|
| unstripped-ir | 1 (45 of 73 programs, alphabetical up to `present`) | genA lifted IR, June 19 pilot; prompt bodies not stored, so not checked | assumed function-level (not checked) | provider not recorded for these rows | DB shows reasoning off, temperature not recorded; no entry in models.json |
| stripped-ir / unstripped-asm / stripped-asm | only `aes_one_round` (AES benchmark program), 2 runs each; see consistency report | genA, July 30 | not checked | Google, DeepInfra, Venice | reasoning off |

### Behaviour (unstripped-ir, 45 programs)
- Block ciphers 0.9 on average, key dependence INDIRECT for nearly all. Stream ciphers 0.85 to 0.95 (chacha20 0.95, a51 0.85 with STRONG). Hashes high (md5sum 0.95, nettle-sha256 0.95) but md5sum labelled NONE.
- Non-crypto code is mixed rather than uniformly low: low for cubic 0.1 and lzw 0.1 and firmware_bitxor_verse1 0.1, but high for nbody 0.85, huffbench 0.85, minver 0.85, bzip2 0.75, matmult-int 0.75, crc32 0.75, adler32 0.75. nsichneu 0.1 and picojpeg 0.0 are low.
- Key dependence labels INDIRECT on many non-crypto programs (huffbench, minver, bzip2, aha-mont64), so it labels many keyless programs as having indirect key dependence.

## Qwen3_Next_80B

**Inputs received:** one partial run only. Same structure as Coder: unstripped-ir, 39 of 73 programs (alphabetical up to `newdes`), genA June 19 pilot, prompt bodies not stored; other variants only `aes_one_round` (July 30, genA; providers Alibaba, DeepInfra, Google); reasoning off in DB, no entry in models.json.

### Behaviour (unstripped-ir, 39 programs)
- Near-saturated scoring: block ciphers 0.95 confusion, 0.9 diffusion, INDIRECT throughout. Non-crypto programs also score very high on confusion and diffusion: cubic 0.95 / 0.92, nbody 0.95 / 0.92, lzw 0.95, huffbench 0.95, minver 0.92, crc32 0.92, with INDIRECT labels. Only `firmware_bitxor_verse1` is 0.0 / 0.0 (NONE) and adler32 / matmult-int / nettle-sha256 get NONE labels with high confusion (0.85 to 0.95).
- So Next_80B does not separate cipher from non-cipher code in the data that exists; this is a statement about the 39 programs scored, and there is no coverage of the later alphabet (stripped variants, whole set).

## Family summary
- Qwen3.7 Flash, Plus and Max agree on ordering: block ciphers and stream ciphers (except the weak toys and RC4 diffusion) score high, hashes score high with key dependence NONE, non-crypto code scores low.
- Key dependence labels follow the input type more than the program: IR gives STRONG/INDIRECT for block ciphers and NONE for hashes; assembly turns most block ciphers INDIRECT and pushes hashes and some non-crypto code to INDIRECT (Flash most strongly).
- Real lightweight block ciphers (simon128_128, speck96_96, kn_cipher) are labelled NONE by Plus and Max in IR when the key is a constant, and NONE for speck96_96 by Flash in stripped-ir only; in combined input they usually become STRONG.
- Several single answers are driven by the prompt content, not model judgement: sha1 assembly is a hex encoder, tea and redpike2 are broken, and in combined prompts the model chooses whether to follow IR or assembly.
- The two older Qwen models have only a partial June pilot and give nearly uniform high scores, with Next_80B scoring even keyless numerics highly.

## Data caveats
- tea and redpike2 prompts were broken; excluded. A RetDec (genC) replacement answer for redpike2 exists in cancelled launches; not used.
- For unstripped-ir, run 1 of Plus (7 programs) and Max (8 programs) is a June genA pilot answer, not the genB launch; those prompt bodies are not stored.
- Coder and Next: one partial run (45 and 39 programs) in one variant; no entry in models.json, so API, reasoning and temperature come from the DB only.
- Group-level statements are based on pooled runs plus the run 1 program tables; I did not recompute run-1-only group averages.
- I did not check the nettle-sha256 assembly prompt for the same missing-body issue as sha1.
- I did not read the side-experiment raw answers, only its analysis summary.
