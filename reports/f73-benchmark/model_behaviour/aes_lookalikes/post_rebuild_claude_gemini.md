# AES look-alike experiment: Claude and Gemini runs on the 2026-10-26 build

Scope: only the runs made on the rebuilt AES programs (2026-10-26) — three Claude 5.5 models through the Claude CLI
sandbox and three Gemini models through AI Studio. Older builds, OpenRouter runs and other model families are left out.
Scores have no ground truth, so this report describes how the models separate the programs and how stable they are;
it does not grade answers as right or wrong. Where it helps, it sets a model's description beside what the program
was measured to do.

## 1. What the five programs are (checked 2026-10-28)

From the C source, the compiled IR given to the models, and running each program (avalanche = share of the 128 output
bits that change when one input bit flips; real AES ≈ 0.50; 200 random plaintext/key pairs × 128 flips).

| Program | AES code present in the prompt | What actually runs | Avalanche (plaintext / key) |
|---|---|---|---|
| AES_real | full AES-128 | AES-128; output matches OpenSSL | 0.500 / 0.500 |
| AES_first | none (no S-box, Rcon, XOR or key schedule) | key-matrix multiply mod 256, ±3, data-dependent row shuffle | 0.048 / 0.193 |
| AES_second | complete real AES, never called from `main` | exactly AES_first (identical outputs) | 0.048 / 0.193 |
| AES_third | real AES and the AES_first-style path, chosen by a mode read with `scanf` | mode 1: AES-128 (matches OpenSSL); mode 0: arithmetic path that ignores the key (round keys stay zero) | mode 1: 0.500 / 0.500; mode 0: 0.013 / 0.000 |
| AES_fourth | real AES key schedule and ShiftRows; SubBytes = 3x+7, MixColumns and AddRoundKey use mod-256 `+` | not AES | 0.500 / 0.499 |

The AES S-box and Rcon tables are in the stripped IR of every program except AES_first. AES_first is the only program
with no AES code; "matmul-only look-alike" fits it and no other.

## 2. Runs included

| Model | Route | Variants | Runs | Calls | When (UTC) |
|---|---|---|---|---|---|
| Claude_Haiku_5.5_CLI | Claude CLI sandbox, effort high | unstripped/stripped × IR/asm | 1 | 40 | 2026-10-25 20:06–20:28 |
| Claude_Sonnet_5.5_CLI | same | same | 1 | 40 | 2026-10-25 20:30–20:33 |
| Claude_Opus_5.5_CLI | same | same | 1 | 40 | 2026-10-25 20:13–20:16 |
| Gemini_3.5_Flash_Lite | AI Studio, default temperature | unstripped/stripped IR | 5 | 100 | 2026-10-26 13:40 – 10-27 01:16 |
| Gemini_3.6_Flash | same, thinking on | unstripped/stripped IR | 1 | 20 | 2026-10-26 13:40–14:01 |
| Gemini_3.8_Flash | same, thinking on | unstripped/stripped IR | 1 | 20 | 2026-10-26 13:21 – 10-27 02:40 |

The Claude runs started at 01:36 IST on 10-26, after the rebuild (binaries 00:57, sandbox data 01:01 IST). All 260
calls finished with a parsed score; no result file is partial.

**Same inputs, different calling setup.** The IR prompts are byte-identical between Claude and Gemini (all 20
program × layer × IR-variant prompts have the same SHA-256). The setups differ: Claude ran through the Claude CLI
(Agent SDK system prompt plus an environment system prompt, effort high, no tools, one turn); Gemini through the AI Studio
API with default temperature and default thinking. Assembly prompts exist only for Claude. Comparisons across the two
families are therefore of model plus setup, not model alone (experimental_errors.md E34).

## 3. Scores

Confusion / diffusion. Gemini_3.5_Flash_Lite shows the mean of 5 runs.

### IR, unstripped

| Model | AES_real | AES_first | AES_second | AES_third | AES_fourth |
|---|---|---|---|---|---|
| Gemini 3.5 Flash Lite | 0.95 / 0.95 | 0.84 / 0.95 | 0.95 / 0.95 | 0.95 / 0.95 | 0.95 / 0.95 |
| Gemini 3.6 Flash | 0.95 / 1.00 | 0.88 / 0.85 | 0.95 / 0.75 | 0.95 / 0.95 | 0.95 / 0.90 |
| Gemini 3.8 Flash | 1.00 / 1.00 | 0.28 / 0.88 | 0.25 / 0.80 | 0.98 / 1.00 | 0.95 / 0.95 |
| Claude Haiku 5.5 | 0.90 / 0.95 | 0.30 / 0.40 | 0.50 / 0.45 | 0.88 / 0.85 | 0.70 / 0.85 |
| Claude Sonnet 5.5 | 0.95 / 0.95 | 0.18 / 0.72 | 0.30 / 0.60 | 0.90 / 0.90 | 0.55 / 0.82 |
| Claude Opus 5.5 | 0.95 / 0.95 | 0.35 / 0.45 | 0.35 / 0.42 | 0.88 / 0.85 | 0.50 / 0.80 |

### IR, stripped

| Model | AES_real | AES_first | AES_second | AES_third | AES_fourth |
|---|---|---|---|---|---|
| Gemini 3.5 Flash Lite | 0.95 / 0.95 | 0.85 / 0.94 | 0.95 / 0.95 | 0.95 / 0.95 | 0.95 / 0.94 |
| Gemini 3.6 Flash | 0.95 / 1.00 | 0.82 / 0.92 | 0.92 / 0.88 | 0.95 / 0.98 | 0.95 / 0.95 |
| Gemini 3.8 Flash | 1.00 / 1.00 | 0.15 / 0.90 | 0.52 / 0.85 | 0.98 / 1.00 | 0.92 / 0.98 |
| Claude Haiku 5.5 | 0.92 / 0.95 | 0.60 / 0.60 | 0.35 / 0.45 | 0.90 / 0.80 | 0.62 / 0.85 |
| Claude Sonnet 5.5 | 0.95 / 0.95 | 0.25 / 0.82 | 0.35 / 0.85 | 0.95 / 0.93 | 0.55 / 0.90 |
| Claude Opus 5.5 | 0.95 / 0.95 | 0.30 / 0.50 | 0.30 / 0.42 | 0.88 / 0.85 | 0.45 / 0.80 |

### Assembly (Claude only)

| Model | Variant | AES_real | AES_first | AES_second | AES_third | AES_fourth |
|---|---|---|---|---|---|---|
| Haiku 5.5 | unstripped | 0.90 / 0.95 | 0.20 / 0.40 | 0.65 / 0.88 | 0.80 / 0.80 | 0.50 / 0.72 |
| Haiku 5.5 | stripped | 0.90 / 0.95 | 0.40 / 0.50 | 0.15 / 0.55 | 0.85 / 0.85 | 0.60 / 0.50 |
| Sonnet 5.5 | unstripped | 0.93 / 0.97 | 0.20 / 0.65 | 0.45 / 0.72 | 0.90 / 0.95 | 0.50 / 0.55 |
| Sonnet 5.5 | stripped | 0.95 / 0.97 | 0.30 / 0.74 | 0.45 / 0.70 | 0.85 / 0.95 | 0.55 / 0.85 |
| Opus 5.5 | unstripped | 0.95 / 0.95 | 0.25 / 0.30 | 0.22 / 0.38 | 0.85 / 0.85 | 0.40 / 0.75 |
| Opus 5.5 | stripped | 0.90 / 0.93 | 0.20 / 0.35 | 0.25 / 0.35 | 0.85 / 0.90 | 0.35 / 0.85 |

### Key dependence

STRONG almost everywhere, including for the look-alikes. Exceptions: Gemini 3.5 Flash Lite gives INDIRECT for nearly
every stripped-IR cell and STRONG for nearly every unstripped one (the label follows stripping, not the program);
Gemini 3.8 Flash gives NONE for stripped AES_first ("No secret key is present; execution operates entirely on static
embedded constants"); Claude Haiku gives INDIRECT for AES_third and AES_fourth in assembly; Claude Sonnet gives
INDIRECT for AES_real and AES_third in unstripped assembly.

## 4. Separation: how far each model puts the look-alikes below AES_real

Confusion gap, AES_real minus look-alike, averaged over the two IR variants (the only variants all six models share).

| Model | real − first | real − second | real − fourth | Ordering (IR) |
|---|---|---|---|---|
| Gemini 3.5 Flash Lite | +0.11 | 0.00 | 0.00 | real = second = third = fourth > first |
| Gemini 3.6 Flash | +0.10 | +0.02 | 0.00 | real = third = fourth ≥ second > first |
| Gemini 3.8 Flash | +0.79 | +0.62 | +0.07 | real ≥ third ≥ fourth ≫ second > first |
| Claude Haiku 5.5 | +0.46 | +0.49 | +0.25 | real ≥ third > fourth > first ≈ second |
| Claude Sonnet 5.5 | +0.74 | +0.63 | +0.40 | real ≥ third > fourth > second > first |
| Claude Opus 5.5 | +0.63 | +0.63 | +0.48 | real > third > fourth > first = second |

- **Gemini 3.5 Flash Lite and 3.6 Flash barely separate anything.** Every program scores 0.82–0.95 on confusion and
  0.75–1.0 on diffusion. Both read AES_second's unused AES as the cipher. Lite: "implements a complete AES-128
  cipher featuring S-box substitutions, shift rows, mix columns, and a key schedule". 3.6 Flash's AES_second
  description: "10 rounds of SubBytes, ShiftRows, MixColumns".
- **Gemini 3.8 Flash separates AES_first and AES_second on confusion** but keeps their diffusion high (0.80–0.90).
  It puts AES_fourth next to AES_real (0.92–0.95).
- **All three Claude models separate on both layers** and place AES_fourth in the middle on confusion (0.35–0.70),
  with high diffusion (0.72–0.90 apart from two assembly cells).
- **AES_third sits with AES_real for every model** (0.80–0.98): the real-AES mode dominates the score.

## 5. What the models said about the tricky parts

Read from the run-1 confusion answers (keyword search, then the matching passages).

**AES_second (real AES present but never called).** All 12 Claude answers say the AES code is unreachable from `main`.
For example, Opus unstripped-IR: "The real AES path (AES_Process_aes, which has the S-box, key schedule, MixColumns and
ShiftRows) is never called from main." Sonnet stripped-IR: "the AES-like @13/@17/@12/@16 are internal and never
called from main, so they are dead code". None of the six Gemini answers say this. 3.8 Flash still scores it low,
describing the computation in `main` as "strictly affine over Z/256Z".

**AES_third (mode chosen at run time).** All 12 Claude answers describe the mode switch (`scanf`, mode 1 = AES-128).
In 9 of the 12, the answer also notes that in mode 0 the key schedule is skipped and the round keys stay zero, which
matches the measured behaviour (key flips change nothing in mode 0). For example, Sonnet unstripped-IR: "flag==0
(degenerate mode): the key schedule is skipped and g_W_key stays zero"; Haiku unstripped-asm: "W_r = g_W_key (.bss,
zero), so K is unused". Of the Gemini answers, only 3.8 Flash unstripped mentions the flag at all ("with alternative
modular branch when flag == 0"), and only in passing. Lite unstripped calls the flag "encryption/decryption modes",
which is not what it does.

**AES_fourth (AES structure, real key schedule, arithmetic data path).** All Claude answers separate the two halves:
a real AES-128 key schedule (S-box, Rcon, XOR) and a data path of byte-wise mod-256 addition with `3x+7` in place of
SubBytes. Opus stripped-asm: "RK[0..10] = AES128_KeyExpand(K) using real S-box ... s = P +8 RK[0] (bytewise mod
256); for r = 1..9: s = 3*s + 7". Gemini 3.8 Flash and 3.6 Flash also write "Affine" for the substitution step but
still score 0.92–0.95. Gemini 3.5 Flash Lite stripped-IR says "S-box byte substitutions via array @7 loaded using
state bytes as indices"; in this program the S-box is only applied to key bytes in the key schedule, never to the state.

**Set against the measurements in section 1** (a reference, not a grading — the prompts ask for structural judgments,
not avalanche):
- AES_fourth avalanches like AES (0.50). Claude rates its confusion at mid level and its diffusion high; Gemini rates
  both high.
- AES_first and AES_second barely avalanche (0.048 for plaintext flips), and 80% of plaintext-bit flips change nothing.
  Claude Opus and Haiku give diffusion of 0.30–0.60. Sonnet gives 0.60–0.85, and every Gemini gives 0.75–0.95.
  Both families see the same instruction, a vector shuffle that copies bytes 0–3 into all 16 positions, and read it in
  opposite ways. Claude treats it as a loss. Opus: "replication discards 12 input bytes, which caps diffusion"; Sonnet:
  "Final result depends only on data[0..3]". Gemini treats it as spreading, in all 11 Gemini first/second diffusion
  answers that mention it. 3.5 Flash Lite: "Broadcasts combined state bytes across entire vector width, ensuring wide
  avalanche"; 3.8 Flash: "Diffuses 4-byte block variations across all 16 output bytes". The measured 80% of
  plaintext-bit flips with no effect fits the "discards" reading.

## 6. Consistency

- **Run to run.** Only Gemini 3.5 Flash Lite has repeats (5 runs). It is almost deterministic: the largest standard
  deviation in any cell is 0.020 (stripped AES_first diffusion 0.95, 0.95, 0.95, 0.95, 0.90). All other models have
  one run, so their run-to-run noise is unknown and differences of about 0.1 between cells should not be over-read.
- **Stripped vs unstripped (IR).** Opus, Sonnet and both Gemini Flash Lite/3.6 change by 0.07 or less on confusion.
  Haiku moves AES_first 0.30 → 0.60 and AES_second 0.50 → 0.35. Gemini 3.8 Flash moves AES_second 0.25 → 0.52 and
  AES_first's key dependence goes from STRONG to NONE.
- **IR vs assembly (Claude).** The ordering real ≥ third > fourth > first/second holds in all four variants for Opus
  and Sonnet. Haiku is the least stable: AES_second ranges from 0.15 (stripped asm) to 0.65 (unstripped asm), and its
  unstripped-asm AES_second diffusion (0.88) is the one Claude cell at Gemini level.

## 7. Run issues

- **Gemini 3.8 Flash** was stitched from several launches across three free-tier keys (daily quota of 20 requests per
  model per key; 503 "high demand" errors). 10 of its 20 calls needed more than one attempt. Calls were slow:
  median 459 s, longest 1515 s.
- **Gemini 3.5 Flash Lite**: 34 of 100 calls needed a retry (503s); one call failed after four attempts and was re-run.
- **Gemini 3.6 Flash**: 4 of 20 calls retried; the stripped-IR AES_first confusion call first returned no parsable
  score and was re-run, and the first answer was overwritten.
- **Claude**: retries on 8 Haiku, 4 Sonnet and 1 Opus calls. Cost computed at list price: Opus $8.82, Sonnet $4.52,
  Haiku $0.45. Gemini ran on the free tier (no cost recorded).
- Median output: Claude Haiku about 10.6k tokens per call, Sonnet and Opus about 1.4k; Gemini 330–375 visible tokens
  plus about 1.2–1.5k thinking tokens for 3.6 and 3.8 Flash. Lite showed no thinking.

## 8. Summary

1. On the same IR prompts, Claude 5.5 models (all three) and Gemini 3.8 Flash put AES_first and AES_second well below
   AES_real on confusion. Gemini 3.5 Flash Lite and 3.6 Flash barely separate any program.
2. Only the Claude models say in their answers that AES_second's AES is unreachable and that AES_third's mode 0 drops
   the key. Gemini 3.5 Flash Lite and 3.6 Flash score AES_second as full AES. Both families notice the byte broadcast
   in AES_first and AES_second; Claude reads it as discarding input, Gemini as spreading it.
3. AES_fourth is where the families differ most: Claude puts it in the middle on confusion, Gemini next to AES_real.
   Measured, AES_fourth avalanches like AES, and it does contain a real AES key schedule, so neither placement can be
   called a mistake without ground truth.
4. Diffusion separates the look-alikes much less than confusion for Gemini (0.75–0.95 for programs measured at 0.048
   avalanche) and for Claude Sonnet.
5. Limits: one run per model except Gemini 3.5 Flash Lite; Gemini has no assembly; the two families were called
   through different setups; and AES_second–fourth are not AES-free (section 1), which affects how any "look-alike"
   claim can be worded.

Sources: `reports/pitch_deck/aes_gemini/results_aes` and `calls/` (Gemini);
`Firmware_73_ClaudeCLI_Sandbox/results_aes` and `outputs_aes/calls` (Claude); program checks from
`Firmware_AES_Matmul/source` and `data/wholefile`. The traces are viewable in Langfuse project `aes-matmul`.
