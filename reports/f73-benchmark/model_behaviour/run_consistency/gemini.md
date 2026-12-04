# Gemini models: run-to-run consistency

Only two Gemini labels have several full runs: Gemini_Flash3.5_Lite (five full runs on all six variants) and Gemini_Flash3.5 (five to six full runs, plus partial extras). Gemini_3.1_Pro and the five June-pilot labels have one run. Method: I compared the stored request prompts (hash of the whole prompt, per program and run slot, from the canonical DB) with the scores. "Prompt version" below is my own labelling of text differences between runs of the same variant: earliest = IR with debug metadata or asm with .loc/.cfi/DEBUG_VALUE lines; middle = debug location tags / directives removed; latest = cleaned further, and for genC a different kind of input (disassembly of the compiled binary, address-named functions in stripped inputs, entry often `main`). tea and redpike2 (broken prompts) are excluded everywhere; later "runs" 6 to 10 of Flash3.5 Lite and runs 6 to 8 of Flash3.5 are those two programs only.

Headline: when two runs saw an identical prompt, the scores stayed close except for a handful of programs; the large run-to-run changes line up with changes of prompt version or of which function was the entry point, with a smaller set of flips on identical input.

## Gemini_3.1_Pro
One full run per variant (genB, earliest version). Its second run exists only for tea and redpike2. Nothing to compare.

## Gemini_Flash3.5_Lite
**Runs and sources (all OpenRouter, mostly provider Google, reasoning on, temperature 0.2, no genA/gen0 data):**

| variant | run 1 | runs 2 to 4 | run 5 |
|---|---|---|---|
| unstripped-ir, stripped-ir | earliest version | middle version | latest version |
| unstripped-asm, stripped-asm | earliest | middle (runs 2 to 5 identical in version) | middle |
| combined-unstripped, combined-stripped | earliest | runs 2 and 3 middle | runs 4 and 5 latest |

All runs are genB inputs launched 1 Sep (run 1) and 8 Sep (runs 2 to 5), one launch per run and variant. A very small number of calls in a few runs were served by "Google AI Studio" instead of Google (two in combined-unstripped run 4, one in unstripped-asm run 2); I did not check whether they differ.

### What changed
- Class-level behaviour is almost constant: block ciphers about 0.9 on both layers in every run and variant; hashes and other crypto 0.6 to 0.85 depending on variant; non-crypto 0.3 to 0.4 confusion. Stream ciphers stay in a narrow band.
- Key dependence for block ciphers is INDIRECT for 25 to 30 of 30 in every run. The label counts barely move; stripped-ir has a few NONE/STRONG in every run.
- Runs on the same version differ by single programs. Examples on identical prompts:
  - `nettle-sha256` unstripped-asm, runs 2, 3, 4 (same prompt): 0.95/0.0 NONE ("data movement, padding, and extraction via calls to external compression functions"); run 5 (same prompt): 0.9/0.95 STRONG ("SHA-256 cryptographic compression achieves maximal bit-dependency spread").
  - `zlib` unstripped-asm run 2 0.9/0.95, run 3 0.85/0.0 (zlib and nettle-sha256 share one prompt, so these two programs flip together).
  - `crc32` stripped-asm run 2 0.4, run 3 0.8, run 4 0.4; `qrduino` stripped-ir run 2 0.75, run 4 0.35; `wikisort` combined-unstripped run 4 0.85, run 5 0.25 (same prompt).
- Changes that coincide with a version change:
  - `sha1` combined-unstripped: run 1 (earliest) 0.95/0.95; run 2 (middle) 0.1/0.85, where the model scored the hex formatter for confusion ("formats a SHA-1 digest into a hexadecimal string") and the SHA-1 core for diffusion; run 4 (latest) 0.85/0.0. The IR entry is the SHA-1 core and the asm entry is the hex formatter in these genB prompts, and the model weights one or the other by run.
  - `nettle-sha256` and `zlib` stripped-asm: run 1 (earliest version) diffusion 0.0, runs 2, 3, 5 about 0.95 (the model reading raw .loc/.cfi-heavy asm versus cleaned asm).
  - `camellia` unstripped-asm: run 1 0.85/0.0, runs 2 and 3 0.85/0.85.
  - `qrduino` stripped-ir run 1 (earliest) 0.35/0.35 vs run 2 (middle) 0.75/0.85.
  - `rsa` unstripped-ir runs 3 and 4 (middle) 0.85 / 0.82 vs run 5 (latest) 0.35/0.65.
- No run-level sign of a provider effect (the few AI Studio calls are not systematically odd).

## Gemini_Flash3.5
**Runs and sources (OpenRouter, reasoning on, 0.2; run 1 of IR/asm is the older June genA data with no stored prompt):**

| variant | run 1 | run 2 | run 3 | runs 4, 5 | run 6 | run 7 |
|---|---|---|---|---|---|---|
| unstripped-ir | June genA, two file launches | 53 programs earliest version (2 Sep) + 18 leftover genA | 18 earliest + 53 latest (stitched from two launches) | latest version, 10 Sep | latest (3 programs genC) | 17 programs only |
| stripped-ir | June genA (compiler-stub entries) | 15 genA + 56 earliest | 14 earliest + 56 latest | latest (run 5 has 3 genC) | 21 latest + 50 genC (address-named functions) | 15 programs only |
| unstripped-asm, stripped-asm | June genA | earliest | middle (runs 3, 4, 5) | middle | genC (binary disassembly), 23 Sep | tea/redpike2 only |
| combined-unstripped | earliest, genB (2 Sep) | latest-of-genB | same | run 4: 66 genB + 5 genC; run 5: genC | tea/redpike2 | tea/redpike2 |
| combined-stripped | earliest | latest-of-genB | same | genC, address-named functions | tea/redpike2 | tea/redpike2 |

Notes: runs are stitched from two launches in the IR variants (launch 727/728 with 1079/1080 etc.), so "run 2" or "run 3" is not one clean sitting. Providers: mostly Google; a few calls AI Studio (11 in combined-unstripped run 1, 3 in stripped-ir run 2, a handful elsewhere) and a handful of unknown-provider calls.

### What changed
- **unstripped-ir.** Class means are nearly identical in runs 1 to 6 across the genA, earliest and latest versions: block 0.97 to 0.98, stream 0.84 to 0.86, hashes 0.82 to 0.85, non-crypto 0.37 to 0.40. Of all variants this is the steadiest. Stream-cipher key dependence: run 1 labels all ten STRONG, later runs 5 or 6 of ten STRONG with the rest INDIRECT (coincides with the move from genA to genB/C input).
- **stripped-ir.** Run 1 is dominated by an input problem: for 37 programs the entry function was a compiler stub (`__do_global_dtors_aux`, a "simple control-flow helper"), giving diffusion 0.0 for ciphers such as chacha20, simon128_128, gost2, newdes. Run 2 differs from run 1 at class level (block diffusion goes from low to near normal, with programs from genB scored on their real entry); the 15 programs still from the genA launch keep diffusion 0.0 (RC2, RC5, RC6, autokey, chacha20). Runs 3 to 5 are stable (block 0.97/0.97). Run 6 (mostly address-named functions) drops: hashes 0.58/0.60, block diffusion 0.89, and `zlib` 0.25/0.0 (it is now the real zlib wrapper, no longer the SHA-256 code).
- **asm.** Runs 2 to 5 are close (block 0.93, diffusion 0.93 to 0.97). Run 6 (binary disassembly input, `FUN_...` names, entry often `main`): block confusion 0.83 to 0.89, key dependence NONE appears for block ciphers (two in stripped-asm run 6), `zlib` flips from 0.95/1.0 to 0.1/0.0 ("standard utility wrapper"), `twofish` unstripped 0.92/1.0 to 0.0/0.0, `aes_one_round` stripped-asm 1.0/1.0 in runs 3 and 5 vs 0.0 INDIRECT in run 6 ("pure implementation of the AES MixColumns transformation ... entirely linear over GF(2)"; the input changed to the MixColumns function).
- **combined.** Runs 1 to 3 close (block 0.98). Runs 4 and 5 on address-named functions (genC): block diffusion 0.88 to 0.92, hashes and other crypto 0.61 to 0.62, non-crypto diffusion 0.41 to 0.43. `twofish` combined-unstripped run 5 scored 0.0/0.0 ("cold/error-handling path. It prints an error message, closes a file descriptor"): the entry function was `@main.cold`. `zlib` falls from 1.0/1.0 to 0.1/0.0 for the same reason as above.
- **Flips on identical prompts.**
  - `sha1` combined-stripped: run 2 0.95/0.95, run 3 0.95/0.15 (same prompt, IR is SHA-1 core and asm is the hex formatter; run 3: "IR shows SHA-1 (strong), but assembly shows hex-formatting (local)"). Combined-unstripped run 2 and 3 diffusion 0.1 vs run 4 0.95.
  - `camellia` unstripped-asm: runs 3 and 4 0.95/1.0, run 5 1.0/0.1 on the same prompt ("relying entirely on external Camellia256 and Streebog calls"). `nettle-sha256` unstripped-asm run 5 diffusion 0.05 vs 1.0 in runs 3 and 4.
  - `firmware_rc4_encrypt_verse1` stripped-ir: runs 3, 4, 5 diffusion 0.0 to 0.1 ("zero structural diffusion or avalanche effect"), run 6 0.65 MODERATE ("plaintext-to-ciphertext mapping remains a localized 1-to-1 XOR"). Run 6 has a different prompt version, so this is not a clean repeat.
  - `nsichneu` and `primecount` combined-stripped run 4 vs 5 (same prompt): 0.35 vs 0.75 and 0.3 vs 0.65.
  - `nbody` and `crc32` unstripped-ir runs 4 to 6 (same prompt) move by 0.15 to 0.3.

### Does it coincide with input or provider change?
Mostly the input. Large swings: Flash3.5 stripped-ir run 1 (stub entries), asm run 6 and combined runs 4 and 5 (new input type, address-named functions, different entry), and programs whose prompt changed from the SHA-256 duplicate to the real file. Smaller swings on identical prompts (sha1, camellia, nettle-sha256, nsichneu) are genuine model variability, concentrated in programs where the prompt has a mismatched or wrapper-only entry. I found no provider-linked pattern, but call counts on AI Studio were too small to test.

## Gemini_Flash2.5 and Gemini_Flash3 (two runs, unstripped-ir only)
Run 1 is the June 3 / 4 pilot (gen0, all 73 programs). Run 2 is a 19 Jun genA launch (Flash2.5 47 programs, Flash3 67 programs; the rest missing). Prompts are not stored, settings not recorded. Flash2.5: block diffusion 0.93 to 0.82 and key dependence moves from a mix of INDIRECT and STRONG to INDIRECT 13 / STRONG 8; non-crypto about 0.74 in run 1 and 0.76 in run 2. Flash3: block 0.93 to 0.94, stream diffusion 0.66 to 0.86, hashes 0.73 to 0.91, non-crypto 0.45 to 0.65. Both moved to higher non-crypto and higher hash scores between runs, and the input changed (gen0 to genA), so I cannot separate prompt and model effects. Programs moving by 0.5 or more in confusion between the two runs: three for Flash2.5, four for Flash3.
Flash2.5 and Flash3 also have a second run of aes_one_round on the other variants (30 Jul, genA, one program each); scores within 0.1 to 0.15 of run 1.

## One-run models
- Gemini_Pro2.5: one run (unstripped-ir, June 4, gen0).
- Gemini_Flash2.5Lite and Gemini_Flash3.1Lite: one run (unstripped-ir, June 19, genA).

## Family summary
- Gemini_Flash3.5_Lite repeats are the most stable in the family; Flash3.5 is stable on unstripped-ir and combined runs 1 to 3.
- Large Flash3.5 changes follow input changes: compiler-stub entries (stripped-ir run 1), binary-disassembly input (asm run 6), address-named stripped functions (combined runs 4, 5), and the duplicated SHA-256 prompt for zlib.
- Flips on identical prompts happen for programs with a mismatched or wrapper-only entry (sha1, camellia, nettle-sha256, zlib).
- Key dependence label counts for block ciphers are steady in Lite and Flash3.5, but stream-cipher labels shifted in Flash3.5 between run 1 and later runs.
- No provider-linked pattern found.

## Data caveats
- Slots are stitched from several launches in most IR runs and in Flash3.5 run 1 to 3; "run k" is not one sitting.
- Prompts are not stored for June (genA, gen0) data, so those runs cannot be compared by input.
- My prompt-version labels come from hashes and text diffs of a few programs (chacha20, crc32, sha1, camellia, zlib), not from a documented version table.
- Runs 6 and above of Flash3.5 are partial (mostly tea and redpike2, which are excluded); run 7 of IR has only 15 to 19 programs.
- Provider differences were not tested.
