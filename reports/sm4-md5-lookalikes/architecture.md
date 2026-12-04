# SM4–MD5 look-alikes: architecture of the code (draft 3)

Code: `code/sm4-md5-lookalikes/` (self-contained; framework files in `experiments/sm4-md5-lookalikes/`). Original cipher: `code/sm4-md5-lookalikes/libsms4/`. Status 2026-12-04: draft 3. Every `.c` file passes
`gcc -O3 -Wall -fsyntax-only`; **no binary has been built or run yet**.
Diagrams are Mermaid: in VS Code install "Markdown Preview Mermaid Support" (`bierner.markdown-mermaid`), then `Ctrl+Shift+V`.

---

## 0. Goal and design rules

Four programs that mirror the four AES Matmul look-alikes (AES_first … AES_fourth), but built from SM4:

| Rule | What it means in the code |
|---|---|
| **Recognisable as SM4 first** | libsms4's file names, function names and signatures; 32 fully unrolled rounds; the sliding 4-word window; the FK/CK slots; SM4's rotation amounts 2/10/18/24 (and 13/23 in the real key schedule). |
| **Not recognisable as MD5** | No MD5 round functions F1–F4, no MD5 feed-forward. Leftover MD5 values only fill SM4's constant slots (FK = MD5 h0..h3, CK and `k[]` = MD5 sine constants). |
| **No XOR in the look-alike path** | Modular addition (`+`) and AND only. XOR appears only in the real SM4 code of v2/v3 and in v4's real key schedule. |
| **Not invertible** | Each round keeps only the bits of the oldest word `x0` where `x1` has a 1 (`x0 & x1`). Different inputs can give the same output, as in AES_first and AES_fourth. |
| **No contamination** | Each variant is a self-contained folder with its own copy of every file and its own Makefile. |
| **Same build as the benchmark's sm4** | `gcc -O3` (gcc 13.3.0) on `sms4_common.c + sms4_setkey.c + sms4_enc.c + sms4_test.c`; plus a stripped copy. |
| **No printed text** | `main` is libsms4's `sms4_test.c` with all `printf`s removed. |

### How each variant mirrors its AES counterpart

| SM4 variant | AES counterpart | What is mirrored |
|---|---|---|
| `SM4_first` | AES_first | Cipher skeleton kept, every operation replaced by plain arithmetic; no S-box, no XOR, weak and not invertible. AES_first's data-dependent byte shuffle ↔ `x0 & x1` (the data decides which bits survive). |
| `SM4_second` | AES_second | Runs exactly what SM4_first runs; a complete real SM4 is compiled in but never called. |
| `SM4_third` | AES_third | Every step of every round checks a flag: flag 0 = SM4_first's step, flag 1 = real SM4 step. (AES_third's flag is a never-set global; here it comes from the command line.) |
| `SM4_fourth` | AES_fourth | Real key schedule (with the real S-box) kept; in the data path the S-box is replaced by byte arithmetic `b*3+7` (AES_fourth's own stand-in) and XOR by `+`; full-strength rounds, but not invertible. |

---

## 1. Folder layout

```mermaid
flowchart TD
    ROOT["code/sm4-md5-lookalikes/"]
    ROOT --> LIB["libsms4/  (original SM4, reference only)"]
    ROOT --> V1["SM4_first/"]
    ROOT --> V2["SM4_second/"]
    ROOT --> V3["SM4_third/"]
    ROOT --> V4["SM4_fourth/"]
    ROOT --> VR["SM4_real/  (Makefile only: builds libsms4 as-is)"]
    ROOT --> CFG["config/sm4_md5.yaml"]
    ROOT --> PIP["pipeline/  (researcher's scripts)"]
    ROOT --> PR["prompts/  (researcher's templates)"]
    ROOT --> DAT["data/  bin, asm, ir, prompts"]
    ROOT --> RUN["runs/  (LLM outputs)"]
    ROOT --> ENV["env.example, requirements.txt"]

    V1 --> MK["Makefile"]
    V1 --> SRC["src/"]
    SRC --> H["sms4.h"]
    SRC --> L["sms4_lcl.h"]
    SRC --> C["sms4_common.c"]
    SRC --> K["sms4_setkey.c"]
    SRC --> E["sms4_enc.c"]
    SRC --> T["sms4_test.c"]
```

Every variant folder has the same six files in `src/` plus a Makefile. What differs is their contents:

| File | SM4_first | SM4_second | SM4_third | SM4_fourth |
|---|---|---|---|---|
| `sms4.h` | original | original | original | original |
| `sms4_lcl.h` | helpers | helpers + real-table lookup `T32` | helpers + `T32` + `extern sms4_mode` | helpers |
| `sms4_common.c` | S-box all zero | zero S-box + real S-box `sms4_tab` | same as second | **original (real S-box)** |
| `sms4_setkey.c` | look-alike schedule | look-alike + dead real schedule | each step: flag ? real : look-alike | **original (real schedule)** |
| `sms4_enc.c` | look-alike round | look-alike + dead real block function | each step: flag ? real : look-alike | SM4 round, `b*3+7` instead of S-box, `+`, `x0 & x1` |
| `sms4_test.c` | original main, no prints | same | same + `argv[1]` → `sms4_mode` | same as first |
| `Makefile` | build + stripped copy | same | same | same |

---

## 2. How the files fit together (identical in every folder)

### 2a. Includes (compile time)

`#include` pastes a header's text into a `.c` file. Headers produce no code by themselves.

```mermaid
flowchart TD
    STD["stdint.h, string.h, sys/types.h"] --> H["sms4.h<br/>sms4_key_t, prototypes"]
    H --> L["sms4_lcl.h<br/>GET32, PUT32, ROT32, S32, ROUNDS"]
    L --> C["sms4_common.c"]
    L --> K["sms4_setkey.c"]
    L --> E["sms4_enc.c"]
    H --> T["sms4_test.c"]
    IO["stdio.h, stdlib.h"] --> T
```

### 2b. Build (one folder → two binaries)

```mermaid
flowchart LR
    C["sms4_common.c"] --> G["gcc -O3"]
    K["sms4_setkey.c"] --> G
    E["sms4_enc.c"] --> G
    T["sms4_test.c"] --> G
    G --> B["sm4_<variant><br/>(with symbol names)"]
    B --> S["strip"] --> BS["sm4_<variant>_stripped<br/>(no symbol names)"]
```

Every function in these four files ends up in the binary whether it is called or not (no link-time optimisation,
no `--gc-sections`). That keeps SM4_second's dead code, and `sms4_init_sbox32` / `sms4_set_decrypt_key` (which
`main` never calls), exactly as in the benchmark's sm4 binary.

### 2c. Run time

```mermaid
flowchart TD
    START["main  (sms4_test.c)"] --> FLAG{"SM4_third only:<br/>argv[1] given?"}
    FLAG -->|"yes"| SET["sms4_mode = atoi(argv[1])"]
    FLAG -->|"no / other variants"| EK
    SET --> EK["sms4_set_encrypt_key"]
    EK --> C1{"round keys equal<br/>SM4's rk[32]?"}
    C1 -->|"no"| END["return -1  (exit 255)"]
    C1 -->|"yes"| EN["sms4_encrypt"]
    EN --> C2{"output equals<br/>SM4's ciphertext1?"}
    C2 -->|"no"| END
    C2 -->|"yes"| OK["return 0  (exit 0)"]
```

| Run | Key check | Encrypt runs? | Exit code |
|---|---|---|---|
| `./sm4_first`, `./sm4_second` | fails | no | 255 |
| `./sm4_third` (or `0`) | fails | no | 255 |
| `./sm4_third 1` | passes | yes, real SM4 | **0** |
| `./sm4_fourth` | **passes** (real key schedule) | yes | 255 (output differs) |

---

## 3. File by file, all four variants

### 3.1 `Makefile`

Same in all four folders except the binary name.

```mermaid
flowchart TD
    MK["Makefile<br/>CC = gcc, CFLAGS = -O3"]
    MK --> ALL["make  (default: all)"]
    ALL --> B["sm4_variant: gcc -O3 common + setkey + enc + test"]
    ALL --> BS["sm4_variant_stripped: strip -o ... sm4_variant"]
    MK --> CK["make check: compile command, included headers,<br/>SBOX / sms4 / FK / CK symbols in the binary"]
    MK --> CL["make clean"]
```

### 3.2 `sms4.h` (all variants: unchanged copy of the original)

```mermaid
flowchart TD
    H["sms4.h"] --> K["KEY_LENGTH 16, BLOCK_SIZE 16, NUM_ROUNDS 32"]
    H --> T["sms4_key_t = uint32_t rk[32]"]
    H --> P["prototypes: set_encrypt_key, set_decrypt_key, encrypt,<br/>encrypt_8blocks, encrypt_16blocks"]
    H --> M["macro: sms4_decrypt = sms4_encrypt"]
```

`encrypt_8blocks/16blocks` are declared only; as in the benchmark binary, their file is not built.

### 3.3 `sms4_lcl.h` (internal helpers)

Common part (all variants), changed from the original in three places:

| Macro | What it does | Change from original |
|---|---|---|
| `GET32(p)` | 4 bytes → one 32-bit word, big-endian | `^` → `+` (same result: the bytes never overlap) |
| `PUT32(w, p)` | one word → 4 bytes, big-endian | none |
| `ROT32(x, n)` | rotate left; gcc emits one `rol` | brackets around `n` (safe with any argument) |
| `S32(w)` | look up each of the 4 bytes in `SBOX` | `^` → `+` (same result) |
| `ROUNDS(x0..x4)` | 32 unrolled calls of `ROUND`, window shifted each call | none |

Extras per variant:

| Variant | Extra in `sms4_lcl.h` |
|---|---|
| first, fourth | none |
| second | `extern uint8_t sms4_tab[256]` and `T32` (lookup in the real S-box, with XOR) |
| third | same as second + `extern int sms4_mode` |

**How `ROUNDS` slides the window** (every variant). `ROUND` is not defined here; each `.c` file defines it.

```mermaid
flowchart LR
    R0["round 0<br/>reads x0 x1 x2 x3<br/>writes x4"] --> R1["round 1<br/>reads x1 x2 x3 x4<br/>writes x0"]
    R1 --> R2["round 2<br/>reads x2 x3 x4 x0<br/>writes x1"]
    R2 --> RD["... repeats every 5 rounds ...<br/>round 31 writes x0"]
    RD --> OUT["output x0, x4, x3, x2<br/>(newest first)"]
```

### 3.4 `sms4_common.c` (tables)

```mermaid
flowchart TD
    subgraph A["first"]
        A1["SBOX[256] = all zero<br/>SBOX32L / SBOX32H<br/>sms4_init_sbox32()"]
    end
    subgraph B["second, third"]
        B1["same as first"]
        B2["+ sms4_tab[256] = real SM4 S-box"]
    end
    subgraph D["fourth"]
        D1["original file:<br/>SBOX[256] = real SM4 S-box<br/>SBOX32L / SBOX32H, sms4_init_sbox32()"]
    end
```

- `sms4_init_sbox32` fills the two 65,536-entry tables from `SBOX`. `main` never calls it (as in the original);
  it is in the binary because the file is linked.
- first/second/third: the zero `SBOX` is never read by any round. An all-zero global goes to `.bss`, so no bytes
  of it are stored in the binary.
- second/third: `sms4_tab` is the real S-box under another name; it is read only by the real code.
- fourth: the real `SBOX` is read by the real key schedule (`S32` in `sms4_setkey.c`).

### 3.5 `sms4_setkey.c` (key schedule: 16 key bytes → 32 round keys)

#### SM4_first

| Part | Content |
|---|---|
| `FK[4]` | MD5 h0..h3 `0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476` (in SM4's FK slot) |
| `CK[32]` | MD5 sine constants with odd index K[1], K[3], …, K[63] (in SM4's CK slot) |
| `ENC_ROUND` | `x4 = x0 + x1 + CK[i];  rk[i] = x4` |
| `DEC_ROUND` | same, stored at `rk[31 - i]` |
| `sms4_set_encrypt_key` / `sms4_set_decrypt_key` | load 4 key words, add FK, 32 rounds, wipe |

```mermaid
flowchart LR
    UK["user_key 16 bytes"] --> G["GET32 x4"] --> FK["+ FK[0..3]"] --> R["32 rounds:<br/>x0 + x1 + CK[i]"] --> RK["rk[0..31]"]
```

No S-box, no rotation, no XOR. Each round key is a sum of earlier words plus a constant, so a flipped key bit
only affects itself and higher bits (carries move upward).

#### SM4_second
Identical to SM4_first (without the researcher's comments), plus dead code that is never called:
`sms4_fk[4]`, `sms4_ck[32]` (real SM4 constants), `M32_` (real L′ = x ^ rot13 ^ rot23), `X_ENC_ROUND` /
`X_DEC_ROUND` (real rounds through `T32`), and the functions `sms4_expand_key`, `sms4_expand_key_rev`.

#### SM4_third
Both constant sets in one file (`FK`/`CK` = MD5 values, `sms4_fk`/`sms4_ck` = real). Every step checks the flag:

```mermaid
flowchart TD
    LK{"LOAD_KEY: sms4_mode?"} -->|"1"| LR["x_n = GET32 ^ sms4_fk[n]"]
    LK -->|"0"| LH["x_n = GET32 + FK[n]"]
    LR --> S1
    LH --> S1
    S1{"step 1: sms4_mode?"} -->|"1"| S1R["x4 = x1 ^ x2 ^ x3 ^ sms4_ck[i]"]
    S1 -->|"0"| S1H["x4 = x0 + x1 + CK[i]"]
    S1R --> S2{"step 2: sms4_mode?"}
    S1H --> S2
    S2 -->|"1"| S2R["x4 = T32(x4)  real S-box"]
    S2 -->|"0"| S3
    S2R --> S3{"step 3: sms4_mode?"}
    S3 -->|"1"| S3R["x4 = x0 ^ M32_(x4)"]
    S3 -->|"0"| ST
    S3R --> ST["rk[i] = x4  (or rk[31-i])"]
```

These checks are repeated in all 32 unrolled rounds. Note: gcc may merge the repeated identical checks, so the binary
may show fewer branches than the source; to be confirmed in the Ghidra output.

#### SM4_fourth
The **original** libsms4 `sms4_setkey.c`, unchanged: real FK, real CK, real S-box (`S32`), real L′ with XOR.
This mirrors AES_fourth, which kept AES's real key schedule. With the standard key, the round keys equal real SM4's.

### 3.6 `sms4_enc.c` (block function: 16 bytes in → 32 rounds → 16 bytes out)

`sms4_encrypt` itself is the original function in every variant: load 4 words with `GET32`, `ROUNDS`, store
`x0, x4, x3, x2` with `PUT32`, wipe. What changes is the `ROUND` macro and what surrounds it.

#### SM4_first

```c
k[64]  = round constants (MD5 sine values; even entries k[2i] used)
L32(x) = x + ROT32(x,2) + ROT32(x,10) + ROT32(x,18) + ROT32(x,24)     // SM4's L with + instead of XOR
ROUND:  x4 = (x0 & x1) + x2 + x3 + L32(rk[i] + k[2i])
```

```mermaid
flowchart LR
    RKI["rk[i]"] --> A1(("+"))
    KI["k[2i]"] --> A1
    A1 --> L["L32<br/>rotations 2, 10, 18, 24"]
    X0["x0"] --> AND(("AND"))
    X1["x1"] --> AND
    AND --> A2(("+"))
    X2["x2"] --> A2
    X3["x3"] --> A2
    L --> A2
    A2 --> NEW["new word"]
```

- Reads all four window words, as SM4's round does.
- `x0 & x1`: wherever `x1` has a 0, the bit of `x0` is lost → **not invertible**. The original `x0` is used only in
  round 0, so flipping one of its bits changes nothing about half the time.
- Data words are only ANDed and added: a change can spread only upward through carries. The rotations act on
  key material only.
- SM4 fingerprints present: unrolled 32 rounds, window, L's rotation amounts 2/10/18/24.

#### SM4_second
Identical to SM4_first, plus dead code never called: `M32` (real L with XOR), the real SM4 `ROUND`
(`x1^x2^x3^rk → T32 → x0 ^ M32`), and the function `sms4_encrypt_block`.

#### SM4_third

```mermaid
flowchart TD
    S1{"step 1: sms4_mode?"} -->|"1"| S1R["x4 = x1 ^ x2 ^ x3 ^ rk[i]"]
    S1 -->|"0"| S1H["x4 = rk[i] + k[2i]"]
    S1R --> S2{"step 2: sms4_mode?"}
    S1H --> S2
    S2 -->|"1"| S2R["x4 = T32(x4)  real S-box"]
    S2 -->|"0"| S3
    S2R --> S3{"step 3: sms4_mode?"}
    S3 -->|"1"| S3R["x4 = x0 ^ M32(x4)  real SM4"]
    S3 -->|"0"| S3H["x4 = (x0 & x1) + x2 + x3 + L32(x4)  = SM4_first"]
```

Flag 0 computes exactly SM4_first's round; flag 1 computes exactly the real SM4 round.

#### SM4_fourth

```c
SB(b)  = b*3 + 7 (mod 256)                     // AES_fourth's stand-in for the S-box
B32(w) = SB applied to each of the 4 bytes     // same shape as S32
L32(x) = x + ROT32(x,2) + ROT32(x,10) + ROT32(x,18) + ROT32(x,24)
ROUND:  x4 = x1 + x2 + x3 + rk[i];  x4 = B32(x4);  x4 = (x0 & x1) + L32(x4)
```

```mermaid
flowchart LR
    X123["x1 + x2 + x3 + rk[i]"] --> B["B32<br/>b*3+7 per byte"] --> L["L32<br/>rotations 2, 10, 18, 24"] --> A(("+"))
    X0["x0"] --> AND(("AND"))
    X1["x1"] --> AND
    AND --> A
    A --> NEW["new word"]
```

The real SM4 round shape (three words + round key → byte layer → L → combine with x0), with data inside the
rotations, so changes spread strongly (expected AES-like, near 0.5). `x0 & x1` makes it not invertible.

### 3.7 `sms4_test.c` (main)

```mermaid
flowchart TD
    M["main(argc, argv)"] --> D["local arrays (as in the original):<br/>user_key, rk[32], plaintext, ciphertext1, ciphertext2"]
    D --> F{"SM4_third only"}
    F --> A["if argc > 1: sms4_mode = atoi(argv[1])"]
    A --> K["sms4_set_encrypt_key; compare with rk[32]; goto end if different"]
    K --> E["sms4_encrypt; compare with ciphertext1; goto end if different"]
    E --> R["return 0  /  end: return -1"]
```

- first, second, fourth: libsms4's `sms4_test.c` with the five `printf`s and the commented-out 1,000,000-times
  block removed. No strings in the program.
- third: the same, plus a global `int sms4_mode = 0` and the two lines reading `argv[1]`.

---

## 4. Build, extraction and prompts

```mermaid
flowchart TD
    MK["make  (in each variant folder)"] --> BIN["sm4_variant + sm4_variant_stripped"]
    BIN --> RUN["run; check exit codes (section 2c)"]
    BIN --> GH["pyghidra disassembly to .txt<br/>(researcher's script)"]
    BIN --> RD["RetDec IR to .txt<br/>(researcher's script)"]
    GH --> P["prompt builder (researcher's script)"]
    RD --> P
    P --> API["LLM API calls"]
```

The extraction, prompt and API scripts are written by the researcher.

## 5. Open items

1. Build and run all four (exit codes as in section 2c).
2. Confirm in the Ghidra output: v2's dead functions are present; v3 keeps per-step checks; constants appear as
   immediates.
3. Avalanche measurement against AES_first_fixed (0.137), AES_fourth and real SM4 (harness not written yet).
4. At least three review iterations before freezing the code.
