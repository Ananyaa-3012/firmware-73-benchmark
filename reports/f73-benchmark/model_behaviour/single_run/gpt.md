# GPT / OpenAI models: single-run behaviour (run 1 only)

Six models from the OpenAI family have benchmark data (73 programs, six input variants): GPT_4.1_Nano, GPT_5.6_Sol,
GPT_5_Mini, GPT_5_Nano, GPT_OSS_120B and GPT_OSS_20b. This file looks only at run 1 of each model, one variant at a
time. Repeat-run behaviour is in `run_consistency/gpt.md`, AES look-alikes in `aes_lookalikes/gpt.md`.
There is no ground truth for the scores; class labels (block cipher, stream cipher, ...) are only a proxy, so
"separates" below means "scores differ between classes", not "is right".

All benchmark prompts for these models are function-level: an entry-point function plus the bodies of the functions it
calls (the "Called functions" block). None is whole-program. Programs `tea` and `redpike2` had broken prompts (cipher
code folded away) and are left out of every judgement below.

Family pattern in one paragraph: the three GPT-5-class models and GPT-OSS-20b give block ciphers high confusion and
diffusion in every variant. They differ in how much they separate the rest. GPT_5.6_Sol and GPT_5_Mini score checksums,
simple numeric code and weak ciphers (xor_cipher, autokey) clearly lower; GPT_5_Nano and GPT_OSS_20b do so less
sharply; GPT_4.1_Nano gives almost every program the same score (0.85 confusion, key dependence INDIRECT).

## GPT_4.1_Nano

**Inputs received (run 1; the only run):**

| variant | runs | input generation / prompt version | level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir | 1 | genB, launched 2026-08-27, raw IR with debug metadata (same size as GPT_5_Mini run 1) | function | provider recorded as OpenAI; API field not recorded | reasoning off; temperature not recorded |
| unstripped-asm, stripped-asm | 1 | genB, 2026-08-27; assembly prompts far longer than GPT_5_Mini run 1 (unstripped asm median roughly four times longer) | function | same | same |
| combined-unstripped, combined-stripped | 1 | genB, 2026-08-27; combined prompts very long (unstripped combined median above 200k characters) | function | same | same |

The model is not in the current `configs/models.json`; settings come from the `runs` table (reasoning flag 0, API and
temperature empty). In the asm variants about half the prompts say "Called functions: None" (checked: 36 of 73
unstripped-asm, 35 of 69 stripped-asm), so the callee body is missing for those programs.

### Behaviour by input variant
- **All variants (they look alike):** confusion is 0.85 for nearly every program, key dependence is INDIRECT for nearly
  every program, diffusion is mostly MODERATE (IR) or STRONG/MODERATE (asm, combined). Block ciphers, stream ciphers,
  hashes, checksums and numeric code all land on the same values. Examples in unstripped-ir: chacha20 0.85, sha1 0.85,
  crc32 0.85, zlib 0.85, nbody 0.85, matmult-int 0.85.
- **IR variants:** rare departures are adler32 (0.05, NONE in unstripped-ir) and a handful of NONE labels. Its stated
  reasoning for xor_cipher (unstripped-ir) is "primarily linear and non-cryptographic" yet it still scored 0.85.
- **asm variants:** a little more spread. xor_cipher drops to 0.2 (unstripped-asm and stripped-asm, WEAK/INDIRECT),
  and diffusion for matmult-int and picojpeg (unstripped-asm) falls to 0.2. Key dependence is INDIRECT for all but one
  program in unstripped-asm.
- **Combined variants:** diffusion shifts upward (many STRONG), confusion stays at 0.85. matmult-int in
  combined-unstripped gets 0.1 (NONE), the only large departure from 0.85 for that program.
- **Stripping:** no visible effect beyond the noise above.
- **Block vs other:** the model does not separate the classes. Real lightweight ciphers simon128_128 and speck96_96 were
  INDIRECT (not NONE) where parsed.

### Interesting / anomalous observations
- Parsing failures: a few answers carry no confusion score or key-dependence label (simon128_128 in stripped-asm and
  both combined variants; firmware_rc4_encrypt_verse1, bzip2 in combined-stripped; cubic in stripped-asm).
- Reasoning text is generic. For unstripped-ir sha1 it says "iterative byte manipulations, rotations ... key dependence
  is indirect", and for zlib "table lookups, modular additions ... consistent with hash function structure". The text
  adapts to the program but the score does not.

## GPT_5.6_Sol

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| all six variants | 5 (run 1 here) | genC (RetDec / objdump-style disassembly, hex addresses), launched 2026-09-30 | function | OpenRouter, pinned to provider OpenAI, Batch API | reasoning on, temperature 0.2 |
| combined-stripped | run 1 | stitched from two launches (3 programs: 3des, RC2, RC5; then 70 programs) 8 minutes apart, same input generation | function | same | same |

Entry points differ from the older genB inputs. In unstripped variants the entry is `main` (or
`benchmark_body.isra.0` for crc32). In stripped variants the entry is an address-named helper (`function_1bd0`,
`FUN_00001320`, ...), which for several programs is a sub-routine, not the cipher or hash core. This is a pipeline
effect and drives some scores below.

### Behaviour by input variant
- **unstripped-ir:** the cleanest separation in the family. Block ciphers 0.9 and above (present 0.98, serpent 0.99,
  aes_one_round 0.97). Stream ciphers high (chacha20 0.98, salsa20 0.95, hc256 0.98) except the simple ones
  (xor_cipher 0.16, autokey 0.31). RC4 (firmware_rc4_encrypt_verse1) got confusion 0.86 but diffusion 0.0. Hashes high
  (whirlpool 0.99, md5sum 0.92, nettle-sha256 0.97). Numeric/checksum code lower (matmult-int 0.27, adler32 0.2,
  crc32 0.27, nbody 0.43), with cubic 0.73 and picojpeg 0.88 as exceptions. Keyless hashes are labelled NONE; ciphers
  STRONG or INDIRECT.
- **stripped-ir:** block ciphers stay high except those whose stripped entry is a sub-routine: aes_one_round falls to
  0.3 (entry `function_1320`, described as a linear step), kn_cipher 0.46 NONE, simon128_128 NONE. sha1 (0.16) and
  whirlpool (0.24) collapse because the entry is a hex-formatting helper ("lowercase hexadecimal encoding of 20
  independent bytes"). md5sum and nettle-sha256 remain 0.94 and 0.97.
- **unstripped-asm:** callee bodies are included for most programs but the visible entry is often a wrapper.
  sha1 scores 0.0 (NONE, "only an unconditional tail transfer to unavailable code"). salsa20 gets confusion 0.95 but
  diffusion 0.0 ("s20_stream internals are unavailable"); chacha20 diffusion 0.22. whirlpool 0.98 is fine.
- **stripped-asm:** the same collapse as stripped-ir for sha1 (0.06), whirlpool (0.2), and aes_one_round 0.0 NONE
  (diffusion 0.74): "f(x) is AES MixColumns: a fixed GF(2)-linear diffusion map ... no key". kn_cipher 0.42 NONE,
  zlib 0.08 ("allocation/retry and file-output scaffolding around zlib uncompress").
- **combined-unstripped:** values track unstripped-ir (sha1 0.88, whirlpool 0.96, aes_one_round 0.93) with a few
  odd diffusion zeros (sha1 diffusion 0.0).
- **combined-stripped:** tracks stripped-ir (sha1 0.14, whirlpool 0.26, aes_one_round 0.38), so adding assembly to the
  IR did not restore the missing context.
- **IR to asm to combined:** block ciphers barely move; hashes and AES depend on which function was the entry point,
  not on the representation. In every variant no answer lacked a score.

### Interesting / anomalous observations
- crc32, all variants: in the genC build the CRC loop is compiled away, so the prompt shows only a seeded LCG loop
  ("fixed-seed LCG with iterative modular reduction ... x only controls redundant repetition", unstripped-ir 0.27,
  diffusion 0.02; unstripped-asm 0.06). The score describes the code shown, not the checksum.
- zlib unstripped-ir 0.68 with diffusion 0.01: "delegates its nonlinear transformation to the opaque compression
  primitive". The model credits confusion to a callee it cannot see but assigns no diffusion.
- Stream cipher RC4: high confusion, diffusion 0.0 in unstripped-ir and unstripped-asm, matching the "RC4 high
  confusion / low diffusion" lead.
- simon128_128 labelled NONE in stripped-ir and kn_cipher NONE in most stripped variants (real block ciphers, key
  dependence NONE).

## GPT_5_Mini

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| all six variants | 5 full (+ 1 to 3 single-program redpike2 reruns) | genB, launched 2026-08-30; raw prompt version (IR keeps debug metadata, asm keeps `.loc/.cfi/DEBUG_VALUE` lines) | function | OpenRouter, provider OpenAI | reasoning on, temperature 0.2 |

In run 1, 5 programs of combined-unstripped and 1 of unstripped-asm are tagged genC in the DB because they were written
later (backfill); I did not check their content. About half the asm prompts have no callee bodies ("Called functions:
None": 36 of 73 in unstripped-asm, 37 of 73 in stripped-asm).

### Behaviour by input variant
- **unstripped-ir / stripped-ir:** block ciphers high (aes_one_round 0.95, serpent 0.95, present 0.93). Hashes high
  (md5sum 0.85, whirlpool 0.9, nettle-sha256 0.92, sha1 0.9). Stream ciphers high (chacha20 0.92, a51 0.85) except
  xor_cipher 0.2 and autokey 0.6. Checksums and numeric code low (crc32 0.15, adler32 0.15, nbody 0.6, matmult-int
  0.45). Anomalies: zlib 0.92 (see below) and simon128_128, speck96_96, kn_cipher labelled NONE in unstripped-ir.
  stripping changes little (aes_one_round 0.95 in both).
- **unstripped-asm / stripped-asm:** block ciphers drop a little (present 0.6, serpent 0.75, simon128_128 0.45 in
  unstripped-asm) and key dependence turns INDIRECT for most programs. sha1 falls to 0.05 in both asm variants (entry is
  `Sha1Digest_toStr`, "byte to hex ASCII mapping"). a51 0.2 and autokey 0.15 in unstripped-asm. firmware_rc4_encrypt_verse1
  gets 0.0 in unstripped-asm ("f(x) = x XOR K ... mapping from x to output is a linear XOR").
- **combined-unstripped / combined-stripped:** like the IR variants again for ciphers (simon128_128 0.9 and 0.92,
  sha1 0.9 and 0.88); checksums rise (crc32 0.7 and 0.8, adler32 0.55 in unstripped), i.e. the extra assembly changed
  how checksums were read.
- **IR vs asm vs combined:** IR and combined agree; assembly is the odd one out, both lower for some ciphers and prone
  to INDIRECT for everything.

### Interesting / anomalous observations
- zlib scored 0.92 STRONG in every variant: for unstripped-ir the model says "f(x) is the SHA-256 compression/digest:
  64-round iterative mixing". The genB zlib prompt contains inlined SHA-256 code (the entry `benchmark_body` is about
  108k characters), so the score is about the hash code present, not zlib. GPT_5_Nano also says SHA-256 here;
  GPT_5.6_Sol (genC, different entry) does not.
- crc32 unstripped-ir 0.15 vs combined-stripped 0.8 (same run): the combined prompt changed the verdict from a plain
  table-driven checksum to a high-confusion routine.
- Keyless-style code sometimes labelled STRONG (autokey in unstripped-ir, run 1: 0.6, STRONG), a milder version of the
  Gemma-style lead.

## GPT_5_Nano

**Inputs received (run 1):** same launch pattern as GPT_5_Mini: genB, launched 2026-08-30, raw prompts, six variants,
OpenRouter / provider OpenAI, reasoning on, temperature 0.2; function-level. Five combined-unstripped and one
unstripped-asm program are tagged genC by timestamp (not verified).

### Behaviour by input variant
- **IR (stripped and unstripped):** block ciphers high but a little lower than GPT_5_Mini (aes_one_round 0.92, serpent
  0.93 in unstripped-ir). Checksums and numeric code are not pushed low: crc32 0.6, nbody 0.78, matmult-int 0.75,
  zlib 0.9 (SHA-256 reading again). xor_cipher 0.25 and autokey 0.52 are the low ones. Simon128_128 and speck96_96
  labelled NONE in both IR variants; kn_cipher INDIRECT.
- **asm variants:** sha1 0.42 (unstripped-asm) and 0.28 (stripped-asm) because the entry is the hex-formatting helper.
  firmware_rc4_encrypt_verse1 diffusion 0.0 (unstripped-asm) while its confusion is 0.92. adler32 stays low at 0.25.
  Key dependence moves to INDIRECT for most programs, as for GPT_5_Mini.
- **combined variants:** ciphers high, diffusion mostly STRONG; checksums crc32 0.28 (unstripped) vs 0.72 (stripped).
- **Block vs other:** the class gap is much smaller than for GPT_5_Mini or GPT_5.6_Sol; hashes and many numeric
  programs score close to the block ciphers.

### Interesting / anomalous observations
- Diffusion 0.0 appears on single answers in an otherwise high-diffusion program (e.g. firmware_rc4_encrypt_verse1
  unstripped-asm and combined-unstripped, both with confusion near 0.9).
- hc256 combined-unstripped and speck96_96 combined-unstripped have unparsable key-dependence labels.

## GPT_OSS_120B

**Inputs received (what exists):**

| variant | runs | input generation | level | provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 1 (19 programs only: 3des through dragon alphabetically) | genA, file launch 2026-06-19 | function | not recorded | not recorded (reasoning flag 0) |
| stripped-ir, unstripped-asm, stripped-asm | 2 each, one program only (aes_one_round) | genA, 2026-07-30; one file launch plus one run via DeepInfra (IR, unstripped-asm) or Together (stripped-asm) | function | DeepInfra / Together | not recorded |
| combined variants | none | | | | |

Only 19 of 73 programs have a run-1 answer for unstripped-ir, so no family-wide judgement is possible.

### Behaviour (unstripped-ir, 19 programs)
Block ciphers high (blowfish 0.92, camellia 0.92, des 0.92, aes_one_round 0.94). Stream ciphers and checksums are
less clean: chacha20 0.92 but a51 0.55, autokey 0.22; crc32 0.68 (NONE, diffusion MODERATE), adler32 0.45, cubic
0.78, bzip2 0.27. RC6 labelled NONE for key dependence while RC2, RC5, 3des are INDIRECT. aes_one_round has one answer
per variant in the other three variants, from two launches each (0.86 and 0.92 in stripped-asm, 0.78 NONE and 0.86
INDIRECT in stripped-ir, 0.68 and 0.86 in unstripped-asm).

## GPT_OSS_20b

**Inputs received (run 1; stitched from many launches):**

| variant | programs with run-1 answers | input generation / prompt version | level | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | all 73 | mostly gen0 pilot answers from 2026-06-03/04 (about 71 programs), a few genA from 2026-06-19; prompt bodies not stored | function | provider not recorded for these | not recorded in DB for these (reasoning flag 0) |
| stripped-ir | 72 | genA, 2026-06-25 | function | many routed providers (e.g. DeepInfra, Novita, Groq, Fireworks, Together, Google) | same |
| unstripped-asm | 69 | genA, 2026-06-25 | function | same set | same |
| stripped-asm | 70 | genA, 2026-06-25 (39) and 2026-06-26 (31) | function | same set | same |
| combined-stripped | 69 | genB, 2026-08-20 | function | many providers | same |
| combined-unstripped | 60 | genB: 45 from 2026-08-20 and 15 from 2026-09-18 labelled local-ollama | function | OpenRouter-style providers plus local Ollama | same |

In the AES database the same model is recorded with OpenRouter, reasoning on and temperature 0.2. Coverage is
incomplete: missing programs in run 1 are 1 (stripped-ir), 4 (unstripped-asm), 3 (stripped-asm), 13
(combined-unstripped) and 4 (combined-stripped); picojpeg is missing in four variants. Which provider answered a given
program is a routing outcome per call, not a controlled setting.

### Behaviour by input variant
- **unstripped-ir:** block ciphers high (aes_one_round 0.95, serpent 0.92, present 0.9), hashes high (sha1 0.9,
  whirlpool 0.92) but diffusion odd in places (nettle-sha256 diffusion 0.3, zlib confusion 0.92 with diffusion 0.05,
  picojpeg diffusion 0.0). Stream ciphers split: chacha20, salsa20, rabbit high, but a51 0.2 and autokey 0.2,
  xor_cipher 0.12. Checksums: crc32 0.3, adler32 0.3. speck96_96 0.35 NONE here, simon128_128 NONE and kn_cipher NONE
  although the others are 0.85 or more.
- **stripped-ir:** block ciphers high (speck96_96 0.92 STRONG, kn_cipher 0.92 INDIRECT), a51 0.85 STRONG (was 0.2
  unstripped). grain 0.3 WEAK, bzip2 0.0 with diffusion 0.0. Key dependence leans INDIRECT.
- **unstripped-asm:** block ciphers a bit lower (present 0.7). Non-crypto code scored high, e.g. matmult-int 0.85,
  adler32 0.9, crc32 0.75, i.e. asm erased the checksum/numeric gap seen in IR.
- **stripped-asm:** the lowest block-cipher scores: speck96_96 0.0 NONE, kn_cipher 0.0 INDIRECT ("uses only linear
  bitwise ... no non-linear primitives"), grain 0.0 NONE, crc32 0.0 IN. Hashes mostly high.
- **combined-unstripped:** ciphers and hashes 0.9 or above; crc32 0.92 and rsa 0.9, so the combined prompt scored
  checksums as high as ciphers. **combined-stripped:** similar, a51 back to 0.82.
- **IR to asm to combined:** the same program swings widely between variants (crc32 0.3, 0.35, 0.75, 0.0, 0.92, 0.8
  across the six variants; matmult-int 0.2, 0.55, 0.85, 0.65, 0.45, 0.15).

### Interesting / anomalous observations
- crc32 unstripped-ir run 1 (a gen0 answer) 0.3 "CRC-style checksum: all operations are XOR, shift, table lookup";
  genA runs later say "f(x) consists solely of function calls, loads ... all linear operations" and score 0.0
  (see `run_consistency/gpt.md`).
- stripped-asm kn_cipher 0.0 and speck96_96 0.0: the model calls real lightweight ciphers linear, so confusion 0.
- grain: confusion 0.92 INDIRECT in unstripped-ir but 0.3 WEAK in stripped-ir and 0.0 NONE in stripped-asm.

## Side experiments (included for completeness, from the existing analysis files, not re-derived)
GPT_5_Nano (OpenRouter) and GPT_OSS_20B_Local (Ollama, gpt-oss:20b with 80k context) took part in the `joint-layers`
(confusion and diffusion asked in one prompt) and `multi-algo` (several programs in one prompt) experiments on the
same genC inputs. The analysis files report that for both models the joint-prompt scores sit close to the separate-prompt
scores on average, and that having other
programs in the prompt moved scores little, with a small amount of leakage of a neighbouring program's name into the
reasoning for both. I did not check these numbers against the underlying CSVs. No other GPT model is in the side
experiments (gpt-oss-120b does not fit local memory).

## Family summary
- GPT_5.6_Sol, GPT_5_Mini and GPT_OSS_20b score block ciphers high in every variant; Sol and Mini also score
  checksums and simple numeric code clearly lower, while GPT_5_Nano compresses that gap and GPT_4.1_Nano gives
  nearly every program 0.85.
- Many of the large single-answer outliers (sha1, whirlpool, aes_one_round, zlib, crc32) trace to which function was the
  entry point or what code the prompt contained (hex-formatting helper, MixColumns step, inlined SHA-256, compiled-away
  CRC loop), not to a misreading of an obvious cipher.
- Stripping symbols mattered mostly through entry-point choice in genC (Sol) and hardly at all in genB; assembly gives
  more INDIRECT labels and lower scores for some ciphers than IR in the GPT-5 mini/nano models.
- RC4 is high confusion and low diffusion for Sol and Mini/Nano, in line with the earlier lead; real lightweight
  ciphers (simon128_128, speck96_96, kn_cipher) get key dependence NONE in several GPT models.
- GPT_OSS_20b swings far more between variants for the same program than the GPT-5 models do.

## Data caveats
- GPT_4.1_Nano: one run only; settings (API, temperature) not recorded; model absent from current `models.json`.
  GPT_4.1 (not Nano) exists in the DB but not in `results_long.csv`, and was not analysed.
- GPT_OSS_120B: 19 programs in one variant plus one program in three others; nothing else.
- GPT_OSS_20b: run 1 is stitched from pilots, genA launches, genB launches and a local Ollama launch; prompt bodies for
  the June pilot answers are not stored in the DB, so their prompt version cannot be checked; coverage has gaps.
- GPT_5_Mini/Nano run 1 uses a different (raw) prompt version from runs 2 to 5; a few programs are tagged genC by
  timestamp only.
- Input generation is inferred from launch time in `canonical.py`, not from the prompt text.
- Group-level reading used scores aggregated by class (block / other crypto / non-crypto); tea and redpike2 excluded.
