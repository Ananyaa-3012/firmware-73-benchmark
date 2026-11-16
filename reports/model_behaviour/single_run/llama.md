# Llama models: single-run behaviour (run 1)

Three Llama labels exist in the benchmark data: Llama3.1_405B, Llama3.2_3B and Llama3.3_70B. Only Llama3.2_3B has a
real attempt at the 73-program benchmark, and even that is partial: about half the programs per variant have a
confusion answer in run 1, and diffusion exists for only a handful. Llama3.1_405B and Llama3.3_70B were run on a
single program, aes_one_round, in all four variants (Llama3.3_70B also has 12 programs for unstripped-ir run 1). None of
the three appears in the combined-variant results, and none is in configs/models.json (checked: no Llama entry
there). The overall pattern is that these models answer almost everything with a confident-looking 0.8 and rarely
separate ciphers from other code; the 3B model also often analyses the wrong function. There is no ground truth for the
scores, and class labels are only a proxy.

## Llama3.1_405B

**Inputs received:**

| variant | runs | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir, stripped-ir, unstripped-asm, stripped-asm | 1 (aes_one_round only) | genA (date-based tag); request bodies stored, whole-program IR or disassembly of 30k to 61k characters | whole-program | OpenRouter-style request with model id `nousresearch/hermes-3-llama-3.1-405b`; provider DeepInfra | request body has temperature 0.2, `reasoning: enabled`; run metadata says reasoning off |

Important: the label "Llama3.1_405B" is in fact the Hermes 3 fine-tune of Llama 3.1 405B, not Meta's own instruct model
(read from the stored request bodies).

### Behaviour by input variant
- Only aes_one_round exists, so there is nothing to say about other crypto or non-crypto code.
- All four variants: confusion 0.8 or 0.9, key_dependence INDIRECT, diffusion 0.8 STRONG. IR gave 0.9, assembly gave 0.8.
- Stripping made no visible difference to the labels. With symbols, the answer names AES parts ("The S-box lookup in
  SubBytes provides non-linearity", unstripped-asm); stripped-ir still says "use of AES S-box lookups" and stripped-asm
  speaks of "iterative XOR mixing".

### Interesting / anomalous observations
- Run 1 stripped-asm diffusion summary is generic: "multiple stages of linear mixing and cascades".
- (Run 2 observations are in the run-consistency report.)

## Llama3.2_3B

**Inputs received (run 1):**

| variant | programs with run-1 confusion / diffusion | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 29 / 8 | genA by date; confusion prompt uses the longer "DEFINITIONS" template; "Function entry: @main" followed by the program's IR | whole-program IR | `meta-llama/llama-3.2-3b-instruct`; Cloudflare (confusion), Cloudflare/Parasail (diffusion) where recorded | temperature 0.2, `reasoning: enabled` in body, metadata says off |
| stripped-ir | 35 / 7 | same template; entry is e.g. `@function_1040` | whole-program IR | same | same |
| unstripped-asm | 42 / 12 | genA by date; shorter-definitions template; "Entry point: .text" then the entire `objdump` listing starting at `.init` | whole-program disassembly | same | same |
| stripped-asm | 47 / 8 | same as unstripped-asm | whole-program disassembly | same | same |

Run 1 is stitched from several launches in each variant: pilot launches on 2026-06-23 (no stored request bodies, so the
prompt cannot be verified), launches on 2026-06-25 and 2026-06-26, and re-runs on 2026-07-25. Where bodies exist the
prompt for a given program is identical across launches (only four program-layers have two different prompts, all in
stripped-ir). Prompts are large (some assembly listings are hundreds of thousands of characters, for example nsichneu).
tea and redpike2 had broken prompts (cipher code folded away); they are listed below but excluded from judgements.

### Behaviour by input variant
- **unstripped-ir.** Nearly everything scores 0.8, ciphers and non-ciphers alike: block ciphers 3des, newdes, present,
  xtea, treyfer 0.8; compression zlib and bzip2 0.8; cubic 0.8; rsa 0.8; picojpeg and qrduino 0.8. Lower values (0.5)
  appear for pc4, prince, sm4 (block ciphers) and for nettle-sha256, nsichneu, slre, wikisort, so low scores do not
  line up with cipher status. sha1 got 0.7 with STRONG key dependence even though it has no key.
- **stripped-ir.** Same flat picture: block ciphers mostly 0.8 (clefia, serpent, twofish, threefish), stream
  ciphers dragon, rabbit, salsa20, grain 0.8, but also matmult-int 0.8, tarfind 0.8, nbody 0.9 STRONG, st 0.8 STRONG,
  md5sum 0.8 STRONG. Key dependence STRONG on keyless programs (nbody, st, md5sum) is a recurring label.
  firmware_rc4_encrypt_verse1 got 0.0 here but 0.8 in unstripped-ir.
- **unstripped-asm.** Much more spread, and not in a cipher-related direction: RC5 0.0, RC6 0.2, RC2 0.3, newdes 0.2,
  hill_cipher 0.0, nbody 0.0, huffbench 0.2, bzip2 0.2, adler32 0.3, wikisort 0.2, while serpent, twofish, cast128, idea,
  clefia 0.8, a51 0.8 STRONG, cubic 0.8, st 0.8.
- **stripped-asm.** The widest spread, with many zeros: crc32 0.0 (key dependence STRONG), adler32 0.0, hc256 0.0,
  autokey 0.0, grain 0.0, bzip2 0.0, matmult-int 0.0, nbody 0.0, threefish 0.0, RC6 0.0, slre 0.0; chacha20 0.5,
  salsa20 0.7, dragon 0.7. Several block ciphers stay at 0.8 (3des, blowfish, newdes, present, serpent, twofish).
- **IR versus assembly.** Switching IR to assembly lowered many scores and made them noisier. Stripping assembly
  produced the most zeros. For IR, stripping changed little.
- **Diffusion (run 1).** Very few programs have it. Where present it is usually 0.8 STRONG (md5sum, minver, whirlpool,
  lzw, picojpeg, slre, ud), with a few MODERATE (blowfish 0.5, prince 0.5, noekeon 0.8) and some 1.0 STRONG
  (noekeon, pc4 in unstripped-asm). idea in stripped-ir gets 0.0 NONE, from a non-answer (see below).
- **tea, redpike2 (broken prompts).** tea scored 0.8 / 0.8 STRONG (unstripped-ir) and redpike2 0.5 (unstripped-asm);
  not interpreted.

### Interesting / anomalous observations
- Wrong function analysed in stripped assembly. The model analyses PLT or library stubs and scores them: crc32
  (stripped-asm) "The function `__cxa_finalize@plt` appears to be a part of the C++ standard library's finalization
  mechanism", score 0.0 with STRONG; hc256 "appears to be a wrapper around `__printf`", 0.0; threefish "stack checking
  mechanism for a cryptographic algorithm", 0.0; chacha20 "`__printf_chk`", 0.5; autokey "The malloc function is a
  simple linear function", 0.0. The stored main_function for these is a `FUN_...` stub, so the listing shown was
  dominated by `.init`/`.plt` and the model never reached the cipher code. This is a prompt-shape effect, not a verdict
  on the program.
- Hallucinated program in unstripped asm: RC5 "reads input from `stdin`, prints a message ... Hello, World!"
  (score 0.0 INDIRECT); sha1 (stripped-asm) "a case-insensitive string comparison", 0.2.
- Keyless programs labelled key-dependent: nbody (stripped-ir) 0.9 STRONG; md5sum (stripped-ir) STRONG; sha1
  (unstripped-ir) STRONG; crc32 (stripped-asm) STRONG.
- Template echo artefact: for pc4 and nsichneu in unstripped-ir the key_dependence field is the literal text
  "NONE | WEAK | INDIRECT | STRONG" (the model copied the schema, with confusion 0.5), so these labels carry no information.
  The raw answer also copies "iterative_mixing | data_dependent_lookup | ..." as the pattern.
- Diffusion non-answers: idea (stripped-ir) diffusion raw output is code ("Here is the code with the requested
  changes: ... import json ... def analyze_diffusion") and was recorded as 0.0 NONE; twofish (unstripped-asm) wrote a
  Python script and was recorded 0.0 NONE.
- Real lightweight ciphers: simon128_128 unstripped-asm 0.6 INDIRECT after describing `expand_simon_128_128`; speck96_96
  0.6; kn_cipher 0.7. Key labels are mostly empty for these, so no key-dependence claim can be made.
- Many run-1 answers have an empty key_dependence (the field was not parsed or was not given); this is common for block
  ciphers in all variants.

## Llama3.3_70B

**Inputs received (run 1):**

| variant | runs | input generation / prompt version | function-level or whole-program | API / provider | reasoning, temperature |
|---|---|---|---|---|---|
| unstripped-ir | 1; 12 programs confusion, 11 diffusion | genA by date (launch of 2026-06-19); no stored request body, prompt not verifiable | not verifiable | provider not recorded | not recorded |
| stripped-ir, unstripped-asm, stripped-asm | 1 (aes_one_round only) | genA; whole-program bodies of 30k to 61k characters | whole-program | `meta-llama/llama-3.3-70b-instruct`; provider not recorded for run 1 | body: temperature 0.2, `reasoning: enabled` |

### Behaviour by input variant
- **unstripped-ir (12 programs, alphabetical start 3des to camellia).** Block ciphers (3des 0.9; RC2, RC5, RC6,
  aes_one_round, blowfish, camellia 0.8) all INDIRECT. Stream ciphers a51 and autokey 0.7 INDIRECT. adler32 is the one
  program given 0.4 and key dependence NONE ("no secret key dependence"), with diffusion 0.6 MODERATE. bzip2 got 0.7
  INDIRECT ("data-dependent look[ups]") and aha-mont64 0.8 INDIRECT. So there is some separation at the checksum end, but the
  compression and number-theory programs are rated close to the ciphers. Diffusion is 0.8 STRONG for nearly all, RC6 0.7
  MODERATE. camellia has no diffusion answer.
- **aes_one_round, all four variants:** confusion 0.8 INDIRECT, diffusion 0.8 to 0.9 STRONG for IR/asm, stripped or not. The
  unstripped answers name AES ("MixColumns and S-box lookups", "round keys"); the stripped answers are generic
  ("iterative mixing and modular arithmetic", "Modular reduction operation").

### Interesting / anomalous observations
- Stripped-ir aes_one_round run 1 justification is only "Modular reduction operation", a fragment instead of a
  sentence, yet it still carries 0.8 INDIRECT.
- Whether the unstripped-ir prompt had callee bodies could not be checked (no stored body).

## Family summary
- Only one model (3B) has benchmark-wide coverage and it is partial; 405B and 70B are essentially a one-program test
  (aes_one_round) plus 12 programs for the 70B.
- The 405B label is the Hermes 3 fine-tune of Llama 3.1 405B, so it should not be read as the plain Meta model.
- On the large models aes_one_round is always seen as non-linear with indirect key dependence and strong diffusion,
  regardless of stripping or IR versus assembly.
- The 3B model scores most IR inputs 0.8 whatever the program; on assembly it is noisy and often scores library stubs
  (PLT, `__printf_chk`) instead of the program, producing zeros for stream ciphers, checksums and even some block ciphers.
- The 3B model mislabels keyless code as key-dependent, copies schema text into fields, and sometimes answers a
  diffusion prompt with code.

## Data caveats
- No Llama model has combined-variant data; no Llama entry in configs/models.json; the ollama side experiment does not
  include any Llama model (its models are gpt-oss-20b, gemma4-26b, gemma3-4b; also checked joint-layers and multi-algo
  model lists).
- Llama3.2_3B run 1 is stitched from up to five launches per variant; the 2026-06-23 pilot launches have no stored
  request body, so for those answers the prompt version is unverified.
- Run-1 diffusion for the 3B covers only 7 to 12 programs per variant; per-program statements about diffusion are thin.
- Llama3.3_70B unstripped-ir covers 12 programs, the first alphabetically; no body stored.
- The per-run JSON files in data/processed/results mostly contain "pending" entries; scores here were taken from the
  scored entries and cross-checked against the canonical DB. Provider is missing for many answers.
- I did not check whether reasoning traces came back, although the request bodies carry `reasoning: enabled`.
