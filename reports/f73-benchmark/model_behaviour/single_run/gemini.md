# Gemini models: single-run behaviour (run 1 only)

Eight Gemini labels are in the 73-program benchmark. Three have run 1 on all six input variants (Gemini_3.1_Pro, Gemini_Flash3.5, Gemini_Flash3.5_Lite). Three June-pilot models have run 1 only on unstripped-ir (Gemini_Flash2.5, Gemini_Flash3, Gemini_Pro2.5), and two lite models also have unstripped-ir only (Gemini_Flash2.5Lite, Gemini_Flash3.1Lite). Gemini_Flash2.5 and Gemini_Flash3 also have a single program (aes_one_round) on the other three variants. Family pattern: block ciphers, stream ciphers and hashes all get high confusion; the separation from non-crypto code comes mostly from the newer models (3.1 Pro, Flash3.5, Flash3.5 Lite), while the June-pilot models (Flash2.5, Pro2.5, Flash2.5Lite) score ordinary non-crypto code high too. There is no ground truth, so everything below describes scores, not accuracy.

tea and redpike2 had broken prompts (cipher code folded away); they are left out of every judgement below.

Two input-pipeline artefacts that matter for every model and that I checked in the stored prompts (Gemini_Flash3.5_Lite slot 1 and 5, Gemini_3.1_Pro, Gemini_Flash3.5 slot 6, IR and asm):
- The `zlib` and `nettle-sha256` prompts contain the same code (a SHA-256 implementation, entry `@benchmark_body`). So a model that calls "zlib" SHA-256 is reading what it was given. The pilot-era Gemini_Flash2.5 also called zlib "sha256_digest ... SHA-256 hashing". Only the newest assembly input (Gemini_Flash3.5 asm run 6) gives zlib its own code.
- `RC2`, `RC5` and `RC6` also share one identical prompt in every IR/asm/combined slot I checked.

## Gemini_3.1_Pro

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | scope | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir | 1 | genB, earliest prompt version (IR with full debug metadata, launches 802/803, 4 Sep) | entry-function prompt (e.g. `@benchmark_body`, `@main`) | OpenRouter, provider Google | on, 0.2 |
| unstripped-asm, stripped-asm | 1 | genB, earliest version (raw compiler asm with .loc/.cfi/DEBUG_VALUE lines; prompts very long, camellia 132k chars) | entry named in prompt (often `main`) | same | same |
| combined-unstripped, combined-stripped | 1 | genB, earliest version | IR and asm together | same | same |

Stripped IR in this input generation still carries the original function names; only debug info was removed (checked on chacha20, sha1 and camellia in the Flash3.5/Lite prompts of the same generation).

### Behaviour by input variant
- **IR (stripped and unstripped, nearly the same).** Block ciphers get confusion and diffusion around 0.95 and mostly STRONG key dependence (25 of 30). Stream ciphers sit lower (chacha20 0.95/1.0, salsa20 0.95/1.0, rabbit 0.9/0.95; autokey 0.35, xor_cipher 0.15). Hashes are high with key dependence NONE (md5sum, sha1, whirlpool near 0.95/1.0). Non-crypto code is the lowest of the family (most programs 0.1 to 0.4 confusion), with a few exceptions: aha-mont64 0.6 to 0.85 and qrduino about 0.6.
- **Assembly.** Block ciphers drop slightly in score and key dependence flips to INDIRECT for almost all (28 of 30 INDIRECT in stripped-asm), where IR gave STRONG. Several programs collapse because the model scored a small wrapper: unstripped-asm camellia 0.1/0.1 ("main function acts as a control-flow orchestrator ... no intrinsic non-linear data transformations"), sha1 0.0/0.0 (it saw a hex-encoder: "straightforward hex encoding of a 20-byte buffer"), nettle-sha256 0.3/0.0 in stripped-asm ("actual non-linear cryptographic mixing occurs in the external _nettle_sha256_compress function").
- **Combined.** Behaves like IR: block ciphers 0.95/0.96, hashes high, non-crypto low. The asm collapses seen above do not appear, so IR dominated when both were given.
- **Stripped vs unstripped.** Very small differences in every layer.

### Interesting / anomalous observations
- `kn_cipher`, a real cipher, got key dependence NONE in stripped-ir and combined-stripped (INDIRECT in the other variants, where it said "algebraic cryptographic primitive (likely MiMC)").
- `firmware_rc4_encrypt_verse1` unstripped-ir: confusion 0.9 STRONG but diffusion 0.1 NONE, reason "input bytes are merely XORed with an independent keystream, resulting in zero structural diffusion". All six variants gave RC4 diffusion near zero.
- `zlib` unstripped-ir: "The code implements the SHA-256 cryptographic hash function" 0.95/1.0. This is the duplicated-input artefact, not a model error of reading.
- `whirlpool` got INDIRECT in two asm cells and md5sum INDIRECT once; keyless programs otherwise NONE.
- Run 2 of this model exists only for tea and redpike2 (excluded).

## Gemini_Flash3.5

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | scope | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 1 | genA, June 2026 lifted-IR launches (two file launches, 18 programs 19 Jun and 55 programs 23 Jun); prompt bodies not stored | not verifiable | OpenRouter, cfg says reasoning on, 0.2 | on, 0.2 (from run config only) |
| stripped-ir | 1 | genA, 21 Jun launch; stripped names are `function_NNNN`; prompt not stored | not verifiable | same | same |
| unstripped-asm, stripped-asm | 1 | genA, 21 Jun launches; prompt not stored | not verifiable | same | same |
| combined-unstripped, combined-stripped | 1 | genB, earliest prompt version, 2 Sep (launches 731/732); mostly provider Google, a handful of calls Google AI Studio | IR+asm together | OpenRouter | on, 0.2 |

### Behaviour by input variant
- **unstripped-ir.** Block ciphers 0.98/0.96, STRONG for 29 of 30. All ten stream ciphers STRONG (it reads the key as explicit input). Hashes high, NONE. Non-crypto code lower (about 0.37 on average): zlib appears as high only through the SHA-256 artefact; bzip2 0.45, crc32 0.65, aha-mont64 0.85, edn 0.35.
- **stripped-ir (run 1 is a broken input, not model behaviour).** Many programs were scored on a compiler stub, not the program. chacha20: 0.05/0.0 NONE, "@function_1230 is a simple control-flow helper ... While the wider module contains a ChaCha20 implementation, this specific function has no connection to it". simon128_128: "@function_1300 is a standard global destructor helper (__do_global_dtors_aux)". bzip2: "compiler-generated destructor helper". 37 of 71 programs got diffusion 0.0; 22 of the 44 block/stream/hash programs. Do not read this as the model failing to see ciphers.
- **Assembly (genA).** Block ciphers 0.91 confusion, 0.99 diffusion, INDIRECT for 28 of 30 (stripped and unstripped alike). Stream ciphers lower (0.74 to 0.77). Hashes 0.78 to 0.80. Non-crypto 0.31 to 0.39.
- **Combined.** Block ciphers 0.97 to 0.98 with 25 to 26 STRONG; stream 0.85; hashes 0.84; non-crypto 0.42 to 0.44 confusion, 0.53 diffusion. Stripped and unstripped nearly identical.
- **Stripped vs unstripped.** Same inside combined and asm; large only in IR, for the stub reason above.

### Interesting / anomalous observations
- `aha-mont64` (Montgomery multiplication, keyless) got key dependence INDIRECT in six of the six variants: "the parameters act as cryptographic keys/inputs, indicating indirect key dependence" (combined-stripped).
- In stripped-ir the real ciphers gost2, newdes and simon128_128 got key dependence NONE with 0.05 confusion; all three are the stub artefact.
- `sha1` combined (run 1): IR and asm point at different functions; the model says "IR defines the SHA-1 hash function ... The assembly shows the hex-formatting of the output" and splits the score (see run-consistency report for how this flips).
- `aes_one_round` is scored 0.9 to 1.0 on both layers in every variant (mentioned because it is the one program that the older Flash2.5/Flash3 labels also have on all variants).

## Gemini_Flash3.5_Lite

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | scope | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| all six variants | 1 | genB, earliest prompt version (debug metadata in IR, .loc/.cfi in asm), 1 Sep (launches 707 to 712) | entry-function prompts; IR size up to 130k chars (chacha20 combined) | OpenRouter, provider Google | on, 0.2 |

### Behaviour by input variant
- **IR.** Block ciphers 0.93 to 0.94 confusion and diffusion, key dependence almost all INDIRECT (26 to 27 of 30; a few NONE or STRONG), so it rarely says STRONG even when the key array is visible. Stream ciphers 0.78 (xor_cipher 0.2, autokey 0.4). Hashes 0.8 with NONE; non-crypto 0.39 confusion and 0.6 diffusion (diffusion higher than the other newer models).
- **Assembly.** Block ciphers 0.89 to 0.90; stream 0.77; hashes drop to 0.56 to 0.66 because of wrapper cases (sha1 0.1/0.2 in stripped-asm and 0.2/0.0 in unstripped-asm; nettle-sha256 0.9/0.0 diffusion; zlib 0.85/0.0); non-crypto 0.28 to 0.31.
- **Combined.** Similar to IR (block 0.93, hashes about 0.82).
- **Stripped vs unstripped.** Small. Block key dependence NONE appears a few times in stripped-ir (23 INDIRECT, 3 NONE, 4 STRONG).

### Interesting / anomalous observations
- `simon128_128` stripped-ir: key dependence NONE: "all inputs and constants are hardcoded within the binary with no external secret or key material supplied". Also NONE for serpent, kn_cipher and speck96_96 in some variants.
- Keyless programs sometimes got a key-dependence label other than NONE: whirlpool in four cells, and md5sum, nettle-sha256, crc32 and zlib once or twice each (checked as counts over the six variants).
- RC4: 0.85/0.85 STRONG (it credits "multi-byte XOR mixing"), unlike 3.1 Pro and Flash3.5 which call RC4 diffusion near zero.

## Gemini_Flash2.5, Gemini_Flash3, Gemini_Pro2.5 (June pilot)

**Inputs received (run 1):**

| model | variant | runs | generation | API / settings |
|---|---|---|---|---|
| Gemini_Flash2.5 | unstripped-ir (73 programs, 3 Jun) | 1 | gen0 pilot, prompt not stored | OpenRouter; reasoning and temperature not recorded in the DB, label absent from current models.json |
| Gemini_Flash3 | unstripped-ir (73, 4 Jun) | 1 | gen0 | same |
| Gemini_Pro2.5 | unstripped-ir (73, 4 Jun) | 1 | gen0 | same |
| Flash2.5, Flash3 | other three variants | one program only (aes_one_round, 30 Jul, genA) | genA | not recorded |

Behaviour (unstripped-ir only):
- **Flash2.5.** Block 0.95/0.93; stream 0.81; hashes 0.8; non-crypto code scored high (about 0.74 confusion, 0.78 diffusion): crc32 0.95, bzip2 0.85, statemate 0.95 (diffusion 0.15, "Minimal diffusion. `select` operations combine single-bit boolean values"). Key dependence NONE for 3des, kn_cipher and simon128_128 in one cell each. Two blank key-dependence cells (RC5, speck96_96) and one blank diffusion.
- **Flash3.** Block 0.93/0.94, key dependence split (12 INDIRECT, 18 STRONG); non-crypto about 0.45; nettle-sha256 0.95/0.15 ("negligible diffusion in the provided IR ... deferring all complex bit-mixing to the external compression function").
- **Pro2.5.** Block 0.93/0.93; non-crypto 0.62 average, key dependence NONE for most non-crypto code; `rsa` scored 0.1/0.7 NONE because the input is a Euclid GCD routine ("computes the GCD via the Euclidean algorithm ... no evidence of secret inputs"). nsichneu 0.8/0.1.

## Gemini_Flash2.5Lite and Gemini_Flash3.1Lite (June pilot, genA)

**Inputs received:** unstripped-ir only, 73 programs, one run each, genA, launched 19 Jun, prompts not stored, settings not recorded.
- **Flash2.5Lite.** The strongest "everything is cipher-like" behaviour in the family: block ciphers 0.86 confusion but only 0.70 diffusion, every block cipher INDIRECT; 18 non-crypto or hash programs got a key dependence other than NONE (INDIRECT) and non-crypto confusion about 0.55 (nbody 0.8, "characteristic of cryptographic or complex computational kernels"; crc32 0.6, "suggesting an indirect dependence on an initial seed"). Diffusion for non-crypto is low (0.1 to 0.3), so confusion and diffusion disagree.
- **Flash3.1Lite.** Block 0.93/0.92, INDIRECT 29 of 30; non-crypto about 0.59 (picojpeg and qrduino 0.85, aha-mont64 and cubic INDIRECT at 0.85/0.85); stream ciphers 0.82/0.82.

## Family summary
- Newer models (3.1 Pro, Flash3.5, Flash3.5 Lite) put block, stream and hash code high and most non-crypto code low; the June-pilot models (Flash2.5, Pro2.5, Flash2.5Lite) are much less separated.
- Key dependence label depends on layer: IR gives mostly STRONG for 3.1 Pro and Flash3.5, assembly gives INDIRECT; Flash3.5 Lite says INDIRECT nearly everywhere. Keyless programs are mostly NONE; aha-mont64 and whirlpool are the repeat exceptions.
- RC4 is high confusion with near-zero diffusion for 3.1 Pro and Flash3.5, high on both for Flash3.5 Lite.
- Assembly prompts, and mismatched IR/asm entries in combined, make the model score a wrapper or hex formatter (sha1, nettle-sha256, camellia).
- Several large effects are input artefacts (zlib = SHA-256 code, RC2/RC5/RC6 identical, Flash3.5 stripped-ir run 1 scored on compiler stubs).

## Data caveats
- Prompt bodies are not stored for the June file launches (all of Flash2.5, Flash3, Pro2.5, Flash2.5Lite, Flash3.1Lite, and Flash3.5 IR/asm run 1); function-level vs whole-program scope there is unverified.
- Gemini_Flash2.5 and Gemini_Flash3 have only one program outside unstripped-ir; Flash2.5Lite, Flash3.1Lite and Pro2.5 have unstripped-ir only.
- Settings for the pilot models are not recorded; Flash3.5 IR/asm run 1 shows reasoning on and 0.2 only from the run config.
- Flash3.5 run 1 is stitched from different launches and generations (genA for IR/asm, genB for combined).
- Prompt-version labels (earliest = debug metadata kept, later = cleaned, newest = binary disassembly / address-named functions) are my reading of text differences in a few programs, not a documented version table.
- I did not check provider effects (a few calls were served by Google AI Studio instead of Google).
