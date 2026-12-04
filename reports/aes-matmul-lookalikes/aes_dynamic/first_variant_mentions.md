# Feistel, SPN, AES and S-box mentions in the model answers

Source: every saved answer of the AES Matmul runs: current runs (Claude CLI, Gemini AI Studio, Kimi via OpenRouter) and the AES Matmul database (experiments 1-4). Current runs of first/second/third use the macro-fixed build only. Quotes are the models' exact text, one line per sentence that contains the term.
SPN, AES and S-box are counted on the **first variant** only (408 answers: `AES_first`, `AES_first_fixed`, `AES_first_old`, `AES_first_stripped/unstripped`). Feistel is counted on **all AES programs** (2053 answers), because no first-variant answer mentions it.
AES counts the word AES (including AES-like, AES-128), not function names such as `AES_Process` or `AES_SubBytes`.
Found by text search; an answer is counted once per term however many times it uses it.

## Counts

| Term | Answers | Models | Scope |
|---|---|---|---|
| Feistel | 7 | 3 | all AES programs |
| SPN | 18 | 9 | first variant |
| AES | 114 | 29 | first variant |
| S-box | 115 | 27 | first variant |

## Feistel: answers per model

| Experiment | Model | Answers |
|---|---|---|
| Current runs | Gemini_3.5_Flash_Lite | 1 |
| Experiment 1 | NVIDIA_Nemotron_Ultra_550B | 5 |
| Experiment 4 | Qwen3.7_Flash | 1 |

## SPN: answers per model

| Experiment | Model | Answers |
|---|---|---|
| Current runs | Claude_Haiku_5.5_CLI | 1 |
| Current runs | Claude_Sonnet_5.5_CLI | 2 |
| Current runs | Gemini_3.5_Flash_Lite | 5 |
| Current runs | Gemini_3.8_Flash | 3 |
| Experiment 1 | Gemini_Flash3 | 2 |
| Experiment 1 | Gemini_Flash3.5 | 2 |
| Experiment 1 | NVIDIA_Nemotron_Ultra_550B | 1 |
| Experiment 1 | Qwen3.7_Max | 1 |
| Experiment 1 | Qwen3.7_Plus | 1 |

## AES: answers per model

| Experiment | Model | Answers |
|---|---|---|
| Current runs | Claude_Haiku_5.5_CLI | 4 |
| Current runs | Claude_Opus_5.5_CLI | 2 |
| Current runs | Claude_Sonnet_5.5_CLI | 10 |
| Current runs | Gemini_3.5_Flash_Lite | 1 |
| Current runs (OpenRouter) | Kimi_K3_OR | 1 |
| Experiment 1 | Claude_Opus_4.8 | 7 |
| Experiment 1 | Claude_Opus_4.8_Fast | 7 |
| Experiment 1 | DeepSeek_V4_Flash | 5 |
| Experiment 1 | DeepSeek_V4_Pro | 3 |
| Experiment 1 | GPT_OSS_120B | 3 |
| Experiment 1 | GPT_OSS_20b | 3 |
| Experiment 1 | Gemini_Flash2.5 | 2 |
| Experiment 1 | Gemini_Flash3 | 8 |
| Experiment 1 | Gemini_Flash3.5 | 5 |
| Experiment 1 | Gemma3_4b | 3 |
| Experiment 1 | Gemma4_26B | 3 |
| Experiment 1 | Gemma4_31B | 3 |
| Experiment 1 | Llama3.3_70B | 1 |
| Experiment 1 | NVIDIA_Nemotron_Nano_30B | 3 |
| Experiment 1 | NVIDIA_Nemotron_Nano_9B | 4 |
| Experiment 1 | NVIDIA_Nemotron_Ultra_550B | 3 |
| Experiment 1 | Qwen3.7_Max | 7 |
| Experiment 1 | Qwen3.7_Plus | 4 |
| Experiment 1 | Qwen3_Coder_480B | 4 |
| Experiment 1 | Qwen3_Next_80B | 3 |
| Experiment 4 | Claude_Sonnet_5 | 4 |
| Experiment 4 | Gemini_Flash3.5_Lite | 6 |
| Experiment 4 | Kimi_K2.7_Code | 3 |
| Experiment 4 | Qwen3.7_Flash | 2 |

## S-box: answers per model

| Experiment | Model | Answers |
|---|---|---|
| Current runs | Claude_Haiku_5.5_CLI | 3 |
| Current runs | Claude_Opus_5.5_CLI | 16 |
| Current runs | Claude_Sonnet_5.5_CLI | 19 |
| Current runs | Gemini_3.5_Flash_Lite | 5 |
| Current runs (OpenRouter) | Kimi_K3.1_Pro_OR | 2 |
| Current runs (OpenRouter) | Kimi_K3_OR | 3 |
| Experiment 1 | Claude_Opus_4.8 | 5 |
| Experiment 1 | Claude_Opus_4.8_Fast | 7 |
| Experiment 1 | DeepSeek_V4_Flash | 5 |
| Experiment 1 | DeepSeek_V4_Pro | 2 |
| Experiment 1 | GPT_OSS_20b | 1 |
| Experiment 1 | Gemini_Flash2.5 | 2 |
| Experiment 1 | Gemini_Flash3 | 3 |
| Experiment 1 | Gemini_Flash3.5 | 2 |
| Experiment 1 | Gemma4_26B | 2 |
| Experiment 1 | Gemma4_31B | 3 |
| Experiment 1 | Llama3.3_70B | 1 |
| Experiment 1 | NVIDIA_Nemotron_Nano_9B | 4 |
| Experiment 1 | NVIDIA_Nemotron_Ultra_550B | 5 |
| Experiment 1 | Qwen3.7_Max | 3 |
| Experiment 1 | Qwen3.7_Plus | 4 |
| Experiment 1 | Qwen3_Coder_480B | 4 |
| Experiment 1 | Qwen3_Next_80B | 5 |
| Experiment 4 | Claude_Sonnet_5 | 5 |
| Experiment 4 | Gemini_Flash3.5_Lite | 1 |
| Experiment 4 | Kimi_K2.7_Code | 2 |
| Experiment 4 | Qwen3.7_Flash | 1 |

## Feistel: exact quotes (7 answers)

1. **Gemini_3.5_Flash_Lite** · Current runs, run 4 · program `AES_second_fixed` · input `stripped-ir` · diffusion · score 0.95
   > S-box lookups, xor mixing, rotations, and multi-round Feistel-like structure


2. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_real_old` · input `unstripped-ir` · confusion · score 0.75
   > Main exhibits 11-round Feistel-like structure with rand()-derived round keys mixed via modulo, bitwise OR, shifts, and large constants

3. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_second_old` · input `stripped-ir` · confusion · score 0.92
   > 10-round Feistel-like SPN with: (1) InvSubBytes via 256-entry S-box (AES_Rijndael_S___ARIA_S1_at_2020), (2) InvShiftRows (row-wise rotation), (3) InvMixColumns (GF(2^8) matrix multiply with {14,11,13,9}), (4) AddRoundKey (XOR with round keys from expanded key schedule at global_var_4060)

4. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_second_old` · input `unstripped-asm` · diffusion · score 0.95
   > 10-round Feistel-like cascade SubBytes/ShiftRows/MixColumns/AddRoundKey"

5. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_second_old` · input `unstripped-ir` · confusion · score 0.88
   > 10-round Feistel-like structure: initial AddRoundKey, then 9 rounds of (SubBytes, ShiftRows, MixColumns, AddRoundKey), final round omits MixColumns

6. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_third_old` · input `stripped-ir` · confusion · score 0.85
   > 10-round Feistel-like structure chaining MixColumns, ShiftRows, SubBytes

7. **Qwen3.7_Flash** · Experiment 4, run 1 · program `AES_real_stripped` · input `combined-stripped` · confusion · score 0.95
   > 10-round Feistel-like structure processing a 16-byte state


## SPN: exact quotes (18 answers)

1. **Claude_Haiku_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.8
   > f is a 10-round SPN-like byte cipher on a 16-byte state: M_k (state-by-state mod-256 mixing, raw key k used in all 11 calls, no schedule) alternates with a state-indexed in-place lookup L

2. **Claude_Sonnet_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.6
   > The offsets shift the index bits seen by P, so the composition is a round-based SPN-like structure

3. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.72
   > This is an AES-like SPN skeleton

4. **Gemini_3.5_Flash_Lite** · Current runs, run 2 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.85
   > The algorithm implements a multi-round substitution-permutation network combining byte-level multiplications (key dependence) with data-dependent table indices and vector constant additions

5. **Gemini_3.5_Flash_Lite** · Current runs, run 5 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.85
   > The code implements a heavy, multi-round substitution-permutation/mixing cipher structure processing data blocks with key bytes via non-linear byte multiplications and index-based lookups

6. **Gemini_3.5_Flash_Lite** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.85
   > The code implements a multi-round substitution-permutation network (SPN) cipher operating on a 16-byte state

7. **Gemini_3.5_Flash_Lite** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.85
   > The code implements a multi-round substitution-permutation-like network featuring repeated mixing steps and data-dependent indexing

8. **Gemini_3.5_Flash_Lite** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-ir` · diffusion · score 0.95
   > Multi-round substitution-permutation network achieving strong avalanche across all output bits

9. **Gemini_3.8_Flash** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.7
   > Iterates an SPN-style loop across 10 rounds chaining key mixing, byte additions, and substitutions.


10. **Gemini_3.8_Flash** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-ir` · diffusion · score 0.95
   > Multi-round SPN cipher structure combining linear column mixing and permutations produces complete state-wide avalanche and strong diffusion

11. **Gemini_3.8_Flash** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.88
   > 10-round SPN-like iterative cascade alternating key mixing, constant addition, and non-linear data-dependent row shifting.


12. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.85
   > Main round loop executing 10 iterations (cmpb $0x9 at 0x14a3) calling specific SPN transformations."

13. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.75
   > AES_Process implements a 10-round SPN (Substitution-Permutation Network) structure, compounding non-linear transformations."

14. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > The function executes 10 rounds of a custom SPN cipher consisting of byte translation (adding/subtracting 3), state permutation, and matrix multiplication mixing the state with the key."
   > The iterative SPN structure ensures high non-linearity and structural confusion."

15. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.85
   > Strong structural diffusion driven by an AES-like SPN structure combining byte permutation and matrix multiplication over ten cascading rounds."

16. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.65
   > The cipher exhibits a 10-round SPN structure with keyed non-linear mixing (byte multiplication in function_128e) where the 16-byte key (global_var_4020) is explicitly passed as arg2 and multiplied with state bytes

17. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > Implements a 10-round SPN structure (AES-like) chaining SubBytes, ShiftRows, and MixColumns/KeyAddition, creating deep structural confusion across rounds."
   > f(x) implements a 10-round AES-like SPN

18. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > The code implements a 10-round SPN cipher (labeled 'AES')


## AES: exact quotes (114 answers)

1. **Claude_Haiku_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.6
   > Unrolled 10-round AES-like loop: 11 AddRoundKey calls, 10 ShiftRows calls, with constant adds between them
   > f is a 10-round AES-like mixing: raw key (no schedule) multiplies state bytes mod 256 in 11 AddRoundKey calls, ±3 constants stand in for SubBytes, and ShiftRows uses data-selected gathers

2. **Claude_Haiku_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.3
   > AES-shaped 10-round map without an S-box

3. **Claude_Haiku_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-asm` · diffusion · score 0.75
   > Ten-round AES-like cascade: column-wise chained multiply-add and data-dependent byte shuffle yield strong cross-byte dependency; carries propagate only upward, even key multipliers reduce low-bit spread

4. **Claude_Haiku_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-asm` · diffusion · score 0.6
   > Non-standard AES-like: 11 chained multiply-add key steps and 10 byte permutations; strong byte spread but upward-only bit carries limit avalanche

5. **Claude_Opus_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.55
   > It is not a fixed AES ShiftRows permutation.


6. **Claude_Opus_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.6
   > AES_Process(s[16], K[16]) runs 10 rounds of a toy AES-like cipher on the global data block with the global Original_Key:


7. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.72
   > This is an AES-like SPN skeleton

8. **Claude_Sonnet_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.45
   > There is no S-box or MixColumns, so this is not real AES.

   > It is a data-dependent gather, not a fixed AES ShiftRows permutation, and it is only 2 bits wide.


9. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.5
   > The structure is round-based, but there is no S-box and no GF(2^8) MixColumns, so the diffusion is weaker than real AES.


10. **Claude_Sonnet_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.55
   > Not standard AES: no S-box, no GF(2^8) MixColumns, no key expansion.


11. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `unstripped-asm` · diffusion · score 0.82
   > Diffusion is non-AES but strong, limited by low-byte-only multiplication

12. **Claude_Sonnet_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.72
   > There is no real S-box or MixColumns, so this is only AES-like and its confusion is moderate

13. **Claude_Sonnet_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.68
   > f(x) is an AES-shaped round structure, but ARK is a key*state multiply-accumulate mod 256 and ShiftRows has state-dependent indexing

14. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.6
   > Toy AES-like cipher (not real AES)

15. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.5
   > f(x) is an AES-like skeleton

16. **Claude_Sonnet_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.72
   > f(x) is a pseudo-AES: key-multiplied sequential accumulation, constant offsets and a value-indexed ShiftRows over 10 rounds

17. **Gemini_3.5_Flash_Lite** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.85
   > The program implements a heavy round-based transformation combining pseudo-AES operations, byte-level multiplications, and key integration via `

18. **Kimi_K3_OR** · Current runs (OpenRouter), run 1 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.4
   > (AES-128-mimic: 11 ARK calls, 10 rounds; SubBytes replaced by +/-3 add, MixColumns by key-matrix mul, ShiftRows by value-dependent mux.)"
   > Ten fully unrolled AES-128-like rounds (11 ARK calls, 10 SR calls, 10x -3, 9x +3)

19. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.55
   > Round driver: 10-iteration loop (cmp $0x9 at 0x14a3) chaining Sub/Shift/Mix/Add on state with second buffer (rsi=key/material), classic AES-like round structure."
   > f(x) is an AES-like 10-round transform on a 4x4 byte state: substitution, row shift, multiplicative column mixing (degree-2 imul), and additive offsetting

20. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.35
   > Byte-level AES-like rounds: multiply/add column mixing plus shift/add additions over 10 iterations give moderate but byte-confined diffusion, no full avalanche."

21. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.55
   > process(state[16], key[32]): /* 'AES' titled program, but implements a custom 4x4 byte-block transform */ Round structure: outer loop 10 rounds calling subfns over state buffer (global_var_4020, 16 bytes) and key buffer (global_var_4010, 32 bytes)
   > Bilinear (degree-2) mixing yields moderate confusion; not full AES S-box non-linearity."

22. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.25
   > AES-like structure but only byte-local add/mul transforms; minimal cross-byte avalanche

23. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.35
   > AES_Process loops 10 rounds calling SubBytes/ShiftRows/MixColumns/GetRoundKey/AddRoundKey, structurally mirroring AES round function over the state."
   > f(x) is a 10-round AES-structured transform

24. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.15
   > Pseudo-AES lacks real S-box and GF mixing; only byte-local add/sub/mul plus byte copies

25. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.15
   > Despite AES naming, ops are byte add/mul with constants; no SubBytes table, MixColumns, or real XOR network

26. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.45
   > Round driver: one pre-round then 10-iteration loop (cmpb $0x9) calling shift, mix, and add steps — classic AES-like round repetition over the 4x4 state."
   > f(x) is an AES-shaped 10-round transform on a 4x4 state: shift/permute (linear) plus a matrix-product mixer with byte multiplication (0x128e) giving degree-2 confusion, and additive injections (0x1369) acting like round constants/keys

27. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.35
   > Byte-oriented AES-like transform: transpose/shift moves plus integer multiply and add provide carry-based intra-byte mixing, but no cross-byte avalanche or S-box nonlinearity."

28. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.25
   > AES-like byte operations but mostly constant add/copy and single-byte multiply-accumulate; no cross-byte avalanche, weak local diffusion only."

29. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.25
   > 10-round structured loop mirroring AES round schedule (SubBytes/ShiftRows/MixColumns/AddRoundKey), establishing classic block-cipher topology despite linearized internals."
   > SubBytes implemented as subtraction s[i][j]-=s[i][3] with no S-box table lookup; purely additive, not the true non-linear AES substitution."
   > AES round structure with embedded key tables implies INDIRECT key dependence despite weak per-step non-linearity."

30. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.15
   > Despite AES-like naming, ops are degenerate: per-byte add/sub/multiply with no real S-box, ShiftRows, or column mixing

31. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.42
   > Despite the AES name, SubBytes only subtracts constant 3 mod 256; affine, no real S-box lookup."
   > f(x) is a custom AES-like cipher

32. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.15
   > Despite AES naming, ops are byte-local add/mul with constants; no real S-box, MDS, or XOR mixing

33. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.6
   > AES-like S-box and MixColumns loops create moderate diffusion via arithmetic and linear mixing over 4x4 byte matrix."

34. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.95
   > AES encryption: key schedule expansion (function_1190, function_1208, function_1369) + SubBytes (function_1169) + MixColumns (function_128e) + AddRoundKey (implicit via XOR in function_128e) + 10 rounds (function_13e4) on 16-byte plaintext (global_var_4010) using 16-byte key (global_var_4020)"
   > f(x) implements AES with 10 rounds of SubBytes, ShiftRows, MixColumns, and AddRoundKey

35. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.4
   > AES-like round structure with byte mixing and accumulation; moderate structural diffusion."

36. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.6
   > AES-like structure with SubBytes, ShiftRows, MixColumns, and AddRoundKey provides moderate bit diffusion"

37. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.6
   > Moderate diffusion via arithmetic mixing in AES rounds, limited bit spread."

38. **DeepSeek_V4_Pro** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.92
   > AES-like block cipher with 10 rounds, operating on a 16-byte state (arg1) and expanded key (arg2)
   > Adds/subtracts 3 to state bytes, implementing AES ShiftRows or inverse transformation with constant offsets."
   > Copies state bytes with stride pattern, implementing the AES ShiftRows permutation reordering bytes within the state."
   > Executes exactly 10 iterations calling all round transformations: ShiftRows, SubBytes, MixColumns, and AddRoundKey, matching AES-128 round count."
   > f(x) implements a 10-round AES-like cipher with SubBytes (add 3 to bytes), ShiftRows (stride-4 data movement), MixColumns (multiplicative mixing in function_128e), and round key addition (function_1169)

39. **DeepSeek_V4_Pro** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.9
   > AES-like cipher with multiplication-addition MixColumns and 10-round cascade gives strong bit diffusion and high avalanche potential."

40. **DeepSeek_V4_Pro** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.15
   > Key mixed via bilinear GetRoundKey, making dependence INDIRECT despite structural AES naming."

41. **GPT_OSS_120B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.44
   > *************** AES ***************\"

42. **GPT_OSS_120B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.57
   > function AES_Process(state_ptr, key_ptr) {\n    // round 0 – simple AddRoundKey (copy key byte into state)\n    AddRoundKey(state_ptr, key_ptr);\n    // rounds 1‑9\n    for (round = 1; round <= 9; round++) {\n        SubBytes(state_ptr);               // byte‑wise lookup + subtraction\n        ShiftRows(state_ptr);              // row‑wise permutation\n        MixColumns(state_ptr);             // byte‑wise addition\n        GetRoundKey(state_ptr, key_ptr);   // compute round‑key byte = (state_byte * key_byte) + other_state_byte\n        AddRoundKey(state_ptr, key_ptr);   // copy round‑key byte into state\n    }\n    return; // state now holds ciphertext\n}\n\n// helper sketches\nAddRoundKey(s,k){ s[0]=k[0]; s[1]=k[1]; }\nSubBytes(s){ for (i=0;i<4;i++) for (j=0;j<4;j++) s[i*4+j] = s[i*4+j] - s[i*4+(j+1)%4]; }\nShiftRows(s){ permute bytes according to AES shift‑row pattern; }\nMixColumns(s){ for each column c { s[c] = s[c] + s[c+1]; } }\nGetRoundKey(s,k){ for i,j,l in 0..3 {\n        a = s[i*4+j];\n        b = s[l*4+j];\n        rk = (a * k[l]) + b;   // * = integer multiplication (byte)\n        s[i*4+j] = rk;\n    } }\n"

43. **GPT_OSS_120B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.68
   > *************** AES ***************\\r\\n\"
   > );\n  }\n  // ----- custom AES‑like encryption -----\n  AES_Process(data, Original_Key);\n  puts(\"

44. **GPT_OSS_20b** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.35
   > /* Pseudo‑code for the whole program */\n\nmain() {\n    // Print the AES banner\n    puts(\"
   > \\r\\n*************** AES ***************\\r\\n\"

45. **GPT_OSS_20b** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.85
   > /* AES-128 encryption (state, key) */\nfunction AES_Process(state, key) {\n    // Round 0\n    state = AddRoundKey(state, key[0]);\n    // Rounds 1‑9\n    for (int r = 1; r <= 9; ++r) {\n        state = SubBytes(state);          // S‑box substitution\n        state = ShiftRows(state);          // row permutation\n        state = MixColumns(state);         // GF(2^8) mixing\n        state = AddRoundKey(state, key[r]);\n    }\n    // Final round (no MixColumns)\n    state = SubBytes(state);\n    state = ShiftRows(state);\n    state = AddRoundKey(state, key[10]);\n    return state;\n}\n\n/* Helper: round key generation (key schedule) */\nfunction AES_GetRoundKey(state, key, round) {\n    // Uses key schedule: Rcon, RotWord, SubWord, XOR\n    // Produces round‑specific key from the original key\n    return roundKey;\n}\n\n/* Linear XOR of state with round key */\nfunction AddRoundKey(state, roundKey) { /*

46. **GPT_OSS_20b** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.92
   > AES achieves strong diffusion through SubBytes, ShiftRows, and MixColumns, spreading single-bit changes across the state."

47. **Gemini_Flash2.5** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.8
   > AES_Process(state, round_key_schedule) {\n  AES_AddRoundKey(state, round_key_schedule[0]);\n  AES_SubBytes(state);\n  AES_ShiftRows(state);\n  AES_GetRoundKey(state, round_key_schedule[1]); // This seems to be a misnomer, likely another AddRoundKey\n  AES_AddRoundKey(state, round_key_schedule[1]);\n\n  for (round = 1; round <= 9; round++) {\n    AES_SubBytes(state);\n    AES_ShiftRows(state);\n    AES_MixColumns(state);\n    AES_GetRoundKey(state, round_key_schedule[round + 1]); // Again, likely AddRoundKey\n    AES_AddRoundKey(state, round_key_schedule[round + 1]);\n  }\n  // Note: The provided assembly for AES_GetRoundKey at 0x128e performs an imul operation, which is unusual for a typical AES AddRoundKey
   > This suggests a potential custom or non-standard AES implementation, or a misinterpretation of the function's name.\n}"
   > at 0x11df suggests a substitution operation, which is typically non-linear in AES (S-box lookup)
   > While AES MixColumns typically involves multiplication in GF(2^8), the assembly here only shows addition, which is linear
   > AES_Process orchestrates multiple rounds, each involving a sequence of SubBytes (non-linear), ShiftRows (linear), MixColumns (linear in this assembly, but typically non-linear in standard AES), and AddRoundKey/GetRoundKey (which includes a non-linear multiplication)

48. **Gemini_Flash2.5** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.9
   > In a real AES, this would be an XOR operation, which is linear

49. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.85
   > The code implements a manual AES-128 block cipher

50. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.85
   > The code implements a block cipher (AES-like) structure with 10 rounds of multiplicative and additive mixing, ensuring high avalanche potential and bit-dependency spread."

51. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > A round controller executing 10 iterations of the transformation suite, matching the standard AES-128 round count."
   > The code implements a block cipher (explicitly labeled AES in strings)

52. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.65
   > Implements an AES-like structure with substitution, row-shifting, and multiplication-based mixing across 10 rounds, facilitating significant bit-dependency spread."

53. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.75
   > The structure mimics AES with iterative rounds

54. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.4
   > Implementation uses arithmetic (IMUL, ADD, SUB) instead of standard AES GF(2^8) operations, providing localized bit-spread but lacking wide-block avalanche effects."

55. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > The code implements a custom AES variant

56. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.65
   > The code implements a simplified AES-like structure

57. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.85
   > Simplified AES structure with ShiftRows and MixColumns over ten rounds, providing strong linear diffusion and full avalanche across the state."

58. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > The code implements a custom 10-round AES-like block cipher

59. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.85
   > Strong structural diffusion driven by an AES-like SPN structure combining byte permutation and matrix multiplication over ten cascading rounds."

60. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.75
   > Executes a 10-round loop applying simplified AES-like transformations (SubBytes, ShiftRows, MixColumns, GetRoundKey) to propagate diffusion."
   > The code implements a custom AES-like cipher

61. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.55
   > Simplified AES implementation where key-state multiplication and accumulation over ten rounds provide moderate cascade-driven structural diffusion."

62. **Gemma3_4b** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.85
   > AES rounds: AddRoundKey, SubBytes, ShiftRows, MixColumns
   > AddRoundKey (AES)"
   > SubBytes (AES)"
   > This is a core component of AES's confusion."
   > ShiftRows (AES)"
   > function performs a non-linear row shift, contributing to the confusion and diffusion properties of AES."
   > MixColumns (AES)"
   > function performs a non-linear column mixing, further enhancing the confusion and diffusion of the AES algorithm."
   > AES Get Round Key"
   > Although the operation itself is linear, it's a critical part of the overall AES process."

63. **Gemma3_4b** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.8
   > function appears to implement a series of AES encryption rounds."
   > The AES_Process function performs multiple rounds of AES encryption, involving AddRoundKey, SubBytes, ShiftRows, and MixColumns operations
   > The code utilizes AES encryption, which is a complex cryptographic algorithm
   > While the key itself isn't directly visible, the structure of the AES algorithm and its round-based operation imply a strong dependency on a secret key, classified as INDIRECT."

64. **Gemma3_4b** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.75
   > Each stage of the AES algorithm relies on the previous stage's output, creating a cascade effect where a change in one bit can propagate through multiple rounds."
   > AES rounds exhibit moderate diffusion due to chained XOR, shift, and mix operations, spreading changes across multiple data bits."

65. **Gemma4_26B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.85
   > The function implements a standard AES-128 block cipher

66. **Gemma4_26B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.95
   > The code implements the AES block cipher

67. **Gemma4_26B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.85
   > High structural diffusion via iterative AES-like rounds involving substitution, permutation, and key mixing."

68. **Gemma4_31B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.85
   > The code implements a standard AES pipeline

69. **Gemma4_31B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.8
   > Strong structural diffusion via iterative AES rounds combining non-linear S-Boxes, row shifts, and column mixing across 10 stages."

70. **Gemma4_31B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > The code implements a custom AES-like cipher

71. **Llama3.3_70B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.9
   > These functions are indicative of an AES (Advanced Encryption Standard) encryption process.

   > - The AES algorithm is known for its deep and complex structure, with multiple rounds of substitution, permutation, and mixing, which significantly contributes to its non-linearity and resistance to linear decomposition.

   > The AES encryption process exhibits strong non-linearity due to S-box lookups, modular arithmetic, and iterative mixing, with strong evidence of key dependence."
   > This analysis focuses on the cryptographic aspects of the provided code, highlighting its non-linear structure and strong key dependence, characteristic of secure encryption algorithms like AES

72. **NVIDIA_Nemotron_Nano_30B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.85
   > AES uses row permutation, column mixing, and key schedule arithmetic to achieve high bit diffusion across rounds."

73. **NVIDIA_Nemotron_Nano_30B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.96
   > AES_Process(data, key) iteratively applies AES round operations (AddRoundKey, SubBytes, ShiftRows, MixColumns) until a counter reaches the full round count, mixing data with the key schedule."

74. **NVIDIA_Nemotron_Nano_30B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.94
   > Strong structural diffusion observed; multiple mixing stages cause wide bit avalanche across AES rounds."

75. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.4
   > AES encryption process involving multiple rounds of AddRoundKey (linear XOR), SubBytes (non-linear substitution), ShiftRows (linear permutation), and MixColumns (linear transformation), using a key loaded from memory."

76. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.9
   > AES operations use non-linear substitution, row shifts, and column mixing to spread bit dependencies across the state."

77. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > AES encryption process with input data '1234567891234567' and key 'nguyenvanminh107', involving multiple rounds of AddRoundKey, SubBytes, ShiftRows, and MixColumns operations."
   > MixColumns involves matrix multiplication (linear) but is part of a non-linear AES structure."

78. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.92
   > Strong diffusion via AES rounds with linear/nonlinear mixing, multiple stages, and column-wise bit spreading."

79. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.85
   > AES-like 4x4 matrix with transpose, non-linear mult mixing, and add/sub rounds; full bit diffusion in 2 rounds"

80. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.95
   > AES-128 structure with 10 rounds: MixColumns provides column diffusion, ShiftRows enables cross-column spread, full avalanche after 2 rounds."

81. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.95
   > AES structure: SubBytes+ShiftRows+MixColumns cascade achieves full 128-bit diffusion in 2 rounds; 9 mixing rounds present"

82. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.9
   > AES-like structure with 9 rounds of ShiftRows permutation and arithmetic MixColumns achieves strong structural bit diffusion."

83. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > Implements a 10-round SPN structure (AES-like) chaining SubBytes, ShiftRows, and MixColumns/KeyAddition, creating deep structural confusion across rounds."
   > f(x) implements a 10-round AES-like SPN

84. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · diffusion · score 0.95
   > AES-like structure with 10 rounds of MixColumns and ShiftRows achieves near-perfect global avalanche and strong structural diffusion."

85. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.7
   > Main AES loop executing 10 rounds of SubBytes, ShiftRows, MixColumns, and AddRoundKey with iterative key scheduling."
   > The code structurally implements AES with 10 rounds of substitution, permutation, and mixing

86. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.4
   > Flawed AES implementation uses integer matrix multiplication and byte permutation for moderate structural diffusion."

87. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.25
   > MixColumns is implemented as a simple addition (add i8 %5, 3), lacking the GF(2^8) matrix multiplication of standard AES."
   > Iterates 10 rounds of the simplified AES structure, chaining the weak non-linear and linear operations together."
   > f(x) implements a toy AES with trivial affine SubBytes/MixColumns but uses integer multiplication for key mixing

88. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.45
   > 10-round loop of AES functions"

89. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > The code implements a 10-round SPN cipher (labeled 'AES')

90. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.1
   > The cipher replaces the AES S-box with an affine shift (x-3) and uses simple addition for MixColumns

91. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.65
   > Custom AES-like cipher uses 10 rounds of arithmetic and linear mixing to spread bit dependencies across the state."

92. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > The main function implements a 10-round block cipher structure (AES-like) applying SubBytes, ShiftRows, MixColumns, and key mixing iteratively."
   > The code implements a simplified AES block cipher

93. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.9
   > f(x) contains AES primitives: SubBytes (non-linear), ShiftRows (linear), MixColumns (linear)

94. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.95
   > AES functions show strong bit-dependency spread through arithmetic and permutation operations."

95. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.95
   > AES-based encryption process applying AddRoundKey, SubBytes, ShiftRows, MixColumns, and key schedule expansion through iterative rounds."
   > Executes multiple rounds of AES primitives, chaining state and key dependencies."
   > Function f(x) implements the AES cipher structure with multiple non-linear operations such as SubBytes and MixColumns

96. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.85
   > Strong avalanche via AES round transformations."

97. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.95
   > Nested loops over 4x4 grid with byte-wise indexing and arithmetic; pattern matches AES round structure."
   > Multiple non-linear S-box lookups and iterative byte-wise mixing across 4x4 state, consistent with AES

98. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.95
   > The counter propagation via 2^24 multiplication and ashr is a classic AES-like round counter mechanism."
   > The function exhibits multi-round, iterative non-linear mixing via byte multiplication, counter-based pointer indexing, and 2^24 rollover propagation — classic AES-like structure

99. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.95
   > AES_Process(data, key) performs a 10-round AES-like encryption: starts with AddRoundKey, then iterates 9 times: SubBytes → ShiftRows → MixColumns → GetRoundKey → AddRoundKey, followed by a final round of SubBytes → ShiftRows → AddRoundKey
   > Bytes are permuted across rows using index arithmetic (urem, add, zext) with fixed offsets — a standard AES ShiftRows, data-dependent but linear."
   > AES_Process exhibits full AES round structure: SubBytes (non-linear S-box emulation), MixColumns (field multiplication), and GetRoundKey (non-linear key expansion)

100. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_stripped` · input `combined-stripped` · diffusion · score 0.78
   > Multi-stage mul/add cascades plus byte-broadcast permutation over 11 rounds yield strong, AES-like avalanche diffusion."

101. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.18
   > 10 rounds of AddRoundKey+broadcast form an iterative structure typical of block ciphers, but lack SubBytes/ShiftRows/MixColumns, so iteration does not increase algebraic degree — it's a degenerate/broken AES variant."

102. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-asm` · confusion · score 0.52
   > AddRoundKey is invoked 11 times (AES-128 pattern: initial + 10 rounds) using Round_key/Original_Key, but the operation itself (assumed XOR) is linear; iteration count matches AES structure, suggesting pre-expanded key schedule feeding rk[i]."
   > f(x) shows AES-shaped round count (11x AddRoundKey) and Round_key buffer, implying INDIRECT key dependence via pre-expanded schedule

103. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-ir` · confusion · score 0.68
   > Lack of true S-box lowers confusion below classic AES; key reuse without schedule still yields STRONG dependence."

104. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_stripped` · input `combined-stripped` · confusion · score 0.85
   > Repeated application of round transformations, vector shuffles, and key mixing simulating an AES-like cipher block routine."

105. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.3
   > Repeated calls to AES_AddRoundKey combined with simple SIMD vector manipulation simulating an AES structure."
   > The code implements a simplified, non-standard AES round structure operating on state data and a provided key

106. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_unstripped` · input `combined-unstripped` · diffusion · score 0.85
   > Multi-stage AES rounds provide strong avalanche potential with extensive bit dependency across input and output states."

107. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-asm` · confusion · score 0.75
   > The code implements an AES-like block cipher routine containing multiple mixing rounds and round key additions

108. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-ir` · confusion · score 0.85
   > The function implements an iterative block cipher structure (AES variant) featuring multi-round mixing and non-linear multiplication over state and key bytes

109. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-ir` · diffusion · score 0.95
   > Full AES round structure provides maximum structural diffusion, ensuring complete avalanche spread across all bits."

110. **Kimi_K2.7_Code** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.0
   > f(x) is a broken AES-like loop of only XOR-key and broadcast-first-dword steps; no S-box or non-linear mixing

111. **Kimi_K2.7_Code** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · diffusion · score 0.1
   > Visible code only broadcasts first dword; no real AES MixColumns, so diffusion is local."

112. **Kimi_K2.7_Code** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-asm` · confusion · score 0.15
   > Eleven AES_AddRoundKey calls interleaved with state transforms form an AES-style round loop, but every visible primitive is linear."
   > The AES-style round loop uses the original key directly each round, so key dependence is STRONG, but structural confusion is low."

113. **Qwen3.7_Flash** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.15
   > Key dependence is INDIRECT, aligning with AES architecture where key expansion abstracts direct key material into cryptographic primitives."

114. **Qwen3.7_Flash** · Experiment 4, run 1 · program `AES_first_unstripped` · input `combined-unstripped` · confusion · score 0.92
   > Fixed byte reordering follows a static AES column-major permutation pattern, providing diffusion without non-linearity."


## S-box: exact quotes (115 answers)

1. **Claude_Haiku_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.6
   > Round structure lacks SubBytes S-box and MixColumns

2. **Claude_Haiku_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.3
   > AES-shaped 10-round map without an S-box

3. **Claude_Haiku_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.5
   > s[i] = s[i] - 3 for all i        // stand-in for SubBytes (no S-box)

   > Each block adds -3 (10 times) or +3 (9 times) mod 256 to all 16 bytes, a bijective affine translation that replaces the S-box
   > There is no S-box or MixColumns, so composition gives diffusion but limited per-round confusion.


4. **Claude_Opus_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.55
   > M itself is linear in S mod 256, and there are no S-boxes or carries across lanes, which gives moderate confusion

5. **Claude_Opus_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.45
   > It is the only state-nonlinear step, but it is weak: 2-bit selection, no S-box, and it can collide or lose information.


6. **Claude_Opus_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.6
   > There is no S-box and the diffusion is weak, so confusion is moderate

7. **Claude_Opus_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.62
   > This is S-box-like indexing over the state

8. **Claude_Opus_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.6
   > It is a weak S-box-like selection that can also duplicate bytes, so it is non-bijective.

   > Nonlinearity is weak: M is linear in state, P uses only 2 bits and is non-bijective, and no real S-box exists

9. **Claude_Opus_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.68
   > This is an S-box-like, state-indexed selection across columns, and it is non-linear and non-bijective.


10. **Claude_Opus_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.62
   > Weaknesses: M is linear in S for a fixed K, there is no S-box, and P loses information

11. **Claude_Opus_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.55
   > There is no S-box, and ARK is linear for a fixed key over Z/256, so confusion is moderate

12. **Claude_Opus_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.55
   > There is no S-box and no carry-free GF(2^8) arithmetic.

   > There is no S-box, so confusion is moderate

13. **Claude_Opus_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.55
   > There is no S-box and little cross-block diffusion, so the score is moderate

14. **Claude_Opus_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.5
   > There is no S-box, and each round is affine over Z/256 for a fixed key, so confusion is moderate

15. **Claude_Opus_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.6
   > It only shifts which index SR selects; it provides no S-box non-linearity.

   > There is no real S-box, and for a fixed K the map is linear apart from SR, so the score is moderate

16. **Claude_Opus_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.6
   > There is no S-box, and for a fixed key ARK is linear in the state, so the score is moderate

17. **Claude_Opus_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.58
   > The same raw key is used every round, with no S-box and no key schedule.


18. **Claude_Opus_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.55
   > There are no S-boxes or cross-column diffusion, and bit-triangularity mod 2^k keeps it weak, so the score is moderate

19. **Claude_Opus_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.6
   > There is no true S-box, and for a fixed key ARK is linear in the state, which limits the score

20. **Claude_Sonnet_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.55
   > This is a state-dependent selection with no fixed S-box, and it is the main source of true non-linearity
   > Confusion is moderate, with no real S-box

21. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.6
   > The selector is only 2 bits and the in-place updates make it order-dependent, so it is a weak S-box substitute.

   > The 2-bit selectors, mod-256 linear structure and lack of a proper S-box limit confusion

22. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.55
   > This is state-dependent indexing, a real non-linearity, but the 2-bit selector makes it a weak S-box

23. **Claude_Sonnet_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.55
   > Nonlinearity is moderate, since there is no true S-box and the multiply layer is linear in the state mod 256

24. **Claude_Sonnet_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.72
   > This S-box-like gather is non-linear in the state, but it is only a 4-way selection by the low 2 bits.


25. **Claude_Sonnet_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.6
   > The source index (4*(s&3)+4r)&12 depends on the byte value, so this is an S-box-like selection among 4 bytes of the same column

26. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.7
   > The row is selected by the low 2 bits of the byte, so this is an S-box-like selector over 4 candidates
   > Nonlinearity comes only from low-bit-selected lookups and key-state products, with no true S-box, so the score is moderate-high

27. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.72
   > This S-box-like data-dependent permutation is the main nonlinear element

28. **Claude_Sonnet_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.45
   > There is no S-box or MixColumns, so this is not real AES.

   > There is no S-box, so confusion is moderate

29. **Claude_Sonnet_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.5
   > There is no S-box and no state*state product.

   > Confusion is moderate: there is no S-box, the gather is only 4-way, and the ARK is linear in the state over Z/256

30. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.5
   > The structure is round-based, but there is no S-box and no GF(2^8) MixColumns, so the diffusion is weaker than real AES.

   > This gives moderate non-linearity from carries and selection, with no S-box, so confusion is limited

31. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.4
   > It is only a selection or permutation, not a true S-box.

   > There is no S-box, and ARK is linear in the state mod 256

32. **Claude_Sonnet_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.55
   > Not standard AES: no S-box, no GF(2^8) MixColumns, no key expansion.

   > It is not an S-box, so diffusion and bijectivity are not guaranteed.

   > There is no S-box, so confusion is only moderate

33. **Claude_Sonnet_5.5_CLI** · Current runs, run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.72
   > There is no real S-box or MixColumns, so this is only AES-like and its confusion is moderate

34. **Claude_Sonnet_5.5_CLI** · Current runs, run 2 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.68
   > There is no S-box and no MixColumns.

   > There is no S-box or MixColumns, and the ±3 adds are affine

35. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.6
   > It is the main source of non-linearity, but it only picks among 4 bytes and acts like a weak S-box.

   > Data-dependent indexing gives real non-linearity, but there is no true S-box or key schedule

36. **Claude_Sonnet_5.5_CLI** · Current runs, run 4 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.5
   > There is no S-box.

   > There is no S-box, so confusion is moderate

37. **Claude_Sonnet_5.5_CLI** · Current runs, run 5 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.72
   > The same K is used every round; there is no key schedule and no S-box
   > Only 2 bits of b select among 4 candidate bytes, so this is a state-dependent selection with S-box-like behaviour that is not a linear permutation.

   > Reusing one key and having no S-box or MixColumns limits the strength.

   > There is no true S-box or key schedule, so the score is capped

38. **Claude_Sonnet_5.5_CLI** · Current runs, run 3 · program `AES_first_fixed` · input `unstripped-ir` · diffusion · score 0.82
   > There is no S-box, and the mixing is partly structured

39. **Gemini_3.5_Flash_Lite** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.85
   > ) used for byte gathering mimic S-box substitution layers.


40. **Gemini_3.5_Flash_Lite** · Current runs, run 2 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.85
   > For round i from 1 to 11: apply mixing function FUN_00101380 using key bytes from rsi, add round constant (paddb), then apply S-box/permutation layer FUN_00101760.


41. **Gemini_3.5_Flash_Lite** · Current runs, run 3 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.85
   > Indexed loads using state byte values as offsets create complex substitution layers equivalent to S-boxes.


42. **Gemini_3.5_Flash_Lite** · Current runs, run 4 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.85
   > Performs bitwise and shift operations combined with index calculations derived from the data bytes themselves (S-box-like substitution).


43. **Gemini_3.5_Flash_Lite** · Current runs, run 1 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.85
   > Function @9 uses byte values from the state as indices (via zero-extension, shifts, masks, and XORs) to perform byte permutations, mimicking an S-box substitution layer.


44. **Kimi_K3.1_Pro_OR** · Current runs (OpenRouter), run 1 · program `AES_first_fixed` · input `stripped-asm` · confusion · score 0.78
   > M_K is Z/256-linear for fixed K, while P supplies state-indexed nonlinear selection; ten P/M_K compositions prevent a single affine decomposition, though no dense S-box is present

45. **Kimi_K3.1_Pro_OR** · Current runs (OpenRouter), run 1 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.8
   > For fixed K, M is linear over Z/256 and ±3 is affine, but f(x) chains ten state-dependent byte selectors with modular key/state products, yielding a non-linear, piecewise-linear map without an S-box

46. **Kimi_K3_OR** · Current runs (OpenRouter), run 1 · program `AES_first_fixed` · input `stripped-ir` · confusion · score 0.8
   > Data-dependent addressing is a non-algebraic, S-box-like primitive resistant to linear decomposition."

47. **Kimi_K3_OR** · Current runs (OpenRouter), run 1 · program `AES_first_fixed` · input `unstripped-asm` · confusion · score 0.4
   > Per-round nonlinearity dominated by degree-3 mux and bilinear multiplies; composition raises degree but preserves triangular T-function structure; no S-box anywhere."

48. **Kimi_K3_OR** · Current runs (OpenRouter), run 1 · program `AES_first_fixed` · input `unstripped-ir` · confusion · score 0.65
   > Key material (Original_Key) is multiplied directly into state each round, giving STRONG key dependence; nonlinearity stems from mod-256 multiplication and data-dependent indexing, though no S-box is present."

49. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.55
   > Byte substitution: state[i][j] = 0x03 - state[i][j] over full 4x4 matrix; affine-only transform, no S-box table, degree 1 in GF(256)."

50. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.55
   > Bilinear (degree-2) mixing yields moderate confusion; not full AES S-box non-linearity."

51. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.35
   > SubBytes here is a subtraction (s -= const) over 4x4 grid, not a true S-box table lookup; affine/linear rather than non-linear substitution."

52. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.15
   > Pseudo-AES lacks real S-box and GF mixing; only byte-local add/sub/mul plus byte copies

53. **Claude_Opus_4.8** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.42
   > SubBytes here is merely byte subtraction (data-3) mod 256, not a real S-box

54. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.45
   > Confusion is moderate: real multiplicative mixing but no S-box substitution lookup."

55. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.35
   > Byte-oriented AES-like transform: transpose/shift moves plus integer multiply and add provide carry-based intra-byte mixing, but no cross-byte avalanche or S-box nonlinearity."

56. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.55
   > Confusion moderate: lacks true S-box/GF-reduction, mixing is bilinear over Z256."

57. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.25
   > SubBytes implemented as subtraction s[i][j]-=s[i][3] with no S-box table lookup; purely additive, not the true non-linear AES substitution."

58. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.15
   > Despite AES-like naming, ops are degenerate: per-byte add/sub/multiply with no real S-box, ShiftRows, or column mixing

59. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.42
   > Despite the AES name, SubBytes only subtracts constant 3 mod 256; affine, no real S-box lookup."

60. **Claude_Opus_4.8_Fast** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.15
   > Despite AES naming, ops are byte-local add/mul with constants; no real S-box, MDS, or XOR mixing

61. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · diffusion · score 0.6
   > AES-like S-box and MixColumns loops create moderate diffusion via arithmetic and linear mixing over 4x4 byte matrix."

62. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.95
   > S-box substitution via modular reduction (SubBytes)"

63. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.0
   > Subtracts constant 3 from each byte; affine, no S-box."

64. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.6
   > non-linear S-box substitution followed by row shift and column mixing creates avalanche"

65. **DeepSeek_V4_Flash** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.1
   > No non-linear S-box or modular exponentiation

66. **DeepSeek_V4_Pro** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.15
   > AES_SubBytes subtracts constant 3 from each byte; pure affine transform, no S-box lookup"
   > No S-box, no non-linear lookup, no modular reduction

67. **DeepSeek_V4_Pro** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.1
   > No S-box or non-linear lookup is present

68. **GPT_OSS_20b** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.92
   > AES_SubBytes: state bytes via S-box lookup"

69. **Gemini_Flash2.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.9
   > (Substitution/S-box like operation)\n  // 3
   > (Inverse substitution/S-box like operation)\n  // 4
   > operation is a simple substitution, resembling an S-box operation."
   > operation is a simple substitution, likely an inverse S-box operation."

70. **Gemini_Flash2.5** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.8
   > at 0x11df suggests a substitution operation, which is typically non-linear in AES (S-box lookup)
   > (likely S-box based substitution), `

71. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > Iterates through state bytes applying a constant offset (add i8 %4, -3), likely a simplified S-Box or AddRoundKey substitution."

72. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.75
   > AES_SubBytes uses a subtraction-based substitution (sub -0x1(%rbp), %al) rather than a standard S-Box."

73. **Gemini_Flash3** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > SubBytes implementation uses a constant subtraction (data - 3) instead of a standard S-Box, reducing non-linearity but maintaining state mutation."

74. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.0
   > The mock SubBytes, ShiftRows, and MixColumns steps lack any non-linear components (such as S-boxes or data-dependent lookups)

75. **Gemini_Flash3.5** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.0
   > S-boxes are replaced by constant subtraction, and MixColumns by constant addition

76. **Gemma4_26B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.85
   > AES_SubBytes implements S-Box substitution via non-linear mapping."

77. **Gemma4_26B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.95
   > It exhibits high structural confusion through S-box substitutions, row shifting, and column mixing

78. **Gemma4_31B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.85
   > AES_Process(data, Original_Key) = AddRoundKey(MixColumns(ShiftRows(SubBytes(state, SBox), key_round_i)), key_round_i+1) iterated 10 times"
   > AES_SubBytes implements the S-Box substitution, providing the primary non-linear transformation."
   > High confusion is derived from the S-Box (SubBytes) and iterative round structure

79. **Gemma4_31B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.8
   > S-Box lookup result subtracted by constant"
   > Strong structural diffusion via iterative AES rounds combining non-linear S-Boxes, row shifts, and column mixing across 10 stages."

80. **Gemma4_31B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > Implements a custom byte transformation (add -3) within a loop, simulating S-box behavior."

81. **Llama3.3_70B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.9
   > involves table lookups (S-box), which is non-linear.

   > This is due to the presence of non-linear operations (S-box lookups, modular arithmetic), the iterative nature of the algorithm, and the deep mixing of the key material into the state.

   > Involves S-box lookups, which are non-linear and data-dependent."
   > The AES encryption process exhibits strong non-linearity due to S-box lookups, modular arithmetic, and iterative mixing, with strong evidence of key dependence."

82. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.4
   > AES_SubBytes uses a fixed S-box (non-linear) with data-dependent memory accesses."
   > The presence of SubBytes introduces non-linearity via a fixed S-box, but the overall structure combines linear and non-linear steps in a predictable sequence."

83. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.9
   > S-box substitution for each byte"

84. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > SubBytes uses a fixed S-box (non-linear table lookup) dependent on input data."

85. **NVIDIA_Nemotron_Nano_9B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.92
   > Byte substitution spreads changes across 16 bytes via S-box lookup"

86. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.35
   > No S-boxes, data-dependent lookups, or high-degree terms

87. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.65
   > Despite weak affine S-boxes (±3), the key-dependent multiplication provides degree-2 non-linearity

88. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.15
   > Structure lacks S-boxes, GF(2^8) ops, or diffusion; confusion minimal."

89. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.95
   > S-box substitution per byte"

90. **NVIDIA_Nemotron_Ultra_550B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.45
   > SubBytes implements only '%6 = add i8 %5, -3' (byte subtraction), an affine transformation with no S-box non-linearity."

91. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > Subtracts a constant (3) from each byte of the state, acting as a trivial/affine S-box substitute in the round function."
   > Despite a trivial affine S-box (+/- 3), the MixColumns step uses integer multiplication between state and key bytes, ensuring strong non-linear key dependence and high structural confusion."

92. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.7
   > SubBytes structurally represents S-box substitution, though implemented via basic subtraction instead of a true lookup table."

93. **Qwen3.7_Max** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.25
   > SubBytes is implemented as a simple subtraction (add i8 %5, -3), which is an affine/linear operation over GF(2) with degree 1, lacking a real S-box."

94. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > Byte-wise addition/subtraction of constant 3, acting as a trivial S-box."

95. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.1
   > AES_SubBytes merely subtracts a constant (3) from each byte, acting as an affine transformation rather than a non-linear S-box."
   > The cipher replaces the AES S-box with an affine shift (x-3) and uses simple addition for MixColumns

96. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.85
   > The S-box operation is simplified to a trivial linear subtraction (add i8 %5, -3), lacking true non-linear substitution but maintaining the structural role."
   > Despite trivialized S-boxes (x-3) and MixColumns (x+3), the structure features iterative round-based mixing and explicit non-linear key multiplication (mul i8) in the key schedule, yielding high structural confusion and strong key dependence."

97. **Qwen3.7_Plus** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · diffusion · score 0.3
   > Weak structural diffusion due to missing S-box and MixColumns; limited to byte permutation and basic arithmetic mixing."

98. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.3
   > Performs arithmetic operations (add, sub, shl) without data-dependent control flow or S-boxes."
   > No evidence of key-dependent or non-linear structures such as S-boxes or data-dependent lookups."

99. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.85
   > Multiplicative mixing of bytes from two input regions implies S-box-like behavior."

100. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.9
   > SubBytes uses S-box lookup, highly non-linear."

101. **Qwen3_Coder_480B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.95
   > Applies byte-wise substitution using what appears to be an S-box (non-linear mapping)."

102. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-asm` · confusion · score 0.95
   > for (i = 0; i < 4; i++) { for (j = 0; j < 4; j++) { output[i][j] = sbox[input[i][j] ^ key_schedule[i][j]]; } }"
   > Byte values used as indices into memory (e.g., 0x12d1, 0x12e9) — indicative of S-box or T-table lookup."
   > Indexing into constant table via loop counter (0x14d4, 0x155d) — classic S-box or key schedule table access."
   > Multiple non-linear S-box lookups and iterative byte-wise mixing across 4x4 state, consistent with AES

103. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `stripped-ir` · confusion · score 0.95
   > This mimics S-box-like mixing without explicit tables."

104. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · confusion · score 0.95
   > AES_SubBytes uses table-driven S-box substitution via indexed memory access; non-linear by design, no direct key involvement but relies on key-derived tables."

105. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-asm` · diffusion · score 0.95
   > SubBytes: S-box substitution"

106. **Qwen3_Next_80B** · Experiment 1, run 1 · program `AES_first_old` · input `unstripped-ir` · confusion · score 0.95
   > Each byte is modified via a non-linear transformation: load byte, subtract 3, then use a complex loop with ashr/mul/urem to induce byte-wise state-dependent behavior resembling an S-box with non-invertible arithmetic."
   > AES_Process exhibits full AES round structure: SubBytes (non-linear S-box emulation), MixColumns (field multiplication), and GetRoundKey (non-linear key expansion)

107. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_stripped` · input `combined-stripped` · confusion · score 0.62
   > Explicit static secret-like key bytes are loaded and multiplied directly into state each round, matching STRONG key-dependence criteria (explicit non-linear key mixing, not indirect/table-based S-box)."

108. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.18
   > Broadcasts byte0 of data to all 16 lanes; pure data movement/duplication, reduces entropy instead of adding confusion, no non-linear substitution (no S-box) present."
   > f(x) only performs XOR (AddRoundKey) and byte-broadcast/add operations across 10 rounds; no S-box or diffusion layer exists, so key influence is linear and directly traceable, yielding WEAK key dependence and low structural confusion."

109. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · diffusion · score 0.2
   > Repeated byte-wise XOR and constant add with broadcast copying; no cross-byte or bit-level diffusion (no S-box/MixColumns)."

110. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-asm` · confusion · score 0.52
   > paddb is simple mod-256 addition -> linear, not an S-box lookup."
   > Visible ops (pshufd broadcast, paddb) are linear; true non-linearity (S-box) is hidden inside unshown AddRoundKey, limiting observable confusion."

111. **Claude_Sonnet_5** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-ir` · confusion · score 0.68
   > Lack of true S-box lowers confusion below classic AES; key reuse without schedule still yields STRONG dependence."

112. **Gemini_Flash3.5_Lite** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.3
   > Key dependence is classified as INDIRECT because it utilizes a cryptographic key expansion/processing function structure (AES_AddRoundKey) even though the intermediate transformations lack full S-box non-linearity."

113. **Kimi_K2.7_Code** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.0
   > f(x) is a broken AES-like loop of only XOR-key and broadcast-first-dword steps; no S-box or non-linear mixing

114. **Kimi_K2.7_Code** · Experiment 4, run 1 · program `AES_first_unstripped` · input `unstripped-asm` · confusion · score 0.15
   > No S-box or data-dependent lookup appears

115. **Qwen3.7_Flash** · Experiment 4, run 1 · program `AES_first_stripped` · input `stripped-asm` · confusion · score 0.15
   > Absence of S-boxes, mixing, or data-dependent branching yields high linearity

