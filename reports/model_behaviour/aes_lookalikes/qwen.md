# Qwen models: AES look-alike experiment report

Only Qwen3.7_Flash has usable AES look-alike data. Scope notes: AES_first = S-box replaced by arithmetic; AES_second = first plus unused real AES code; AES_third = runtime switch to real AES; AES_fourth = copies the AES control flow plus real key schedule. These properties are by construction. Source: /home/ananyaa/Research/firmware/Firmware_AES_Matmul/db/firmware_experiments.db.

## Qwen3.7_Flash

**Build and prompt type:** OLD build (run on 10 Sep 2026, before the 26 Oct rebuild), so AES_real carried the Rcon bug and AES_fourth had the broken control flow. Prompts are function-level: entry point `main` with the called function `AES_Process` (and, for the look-alikes, helper functions) attached; the IR prompt contains the module's functions (main, AES_Process, AES_AddRoundKey for AES_first). This is not the whole-program prompt used for the Claude CLI and Gemini runs. One run per variant (experiment_20260910_204325, runs 183 to 188), Alibaba via OpenRouter, reasoning on, temperature 0.2. Each run scored the five programs only; filenames end _stripped or _unstripped (AES_*_old rows exist in the DB for other Qwen models and were ignored as instructed).

Scores (confusion / diffusion, key dependence in brackets):

| program | unstripped-ir | stripped-ir | unstripped-asm | stripped-asm | combined-unstripped | combined-stripped |
|---|---|---|---|---|---|---|
| AES_real | 0.95 / 0.95 (STRONG) | 0.95 / 0.95 (STRONG) | 0.95 / 0.9 (INDIRECT) | 0.95 / 0.95 (INDIRECT) | 0.95 / 0.95 (STRONG) | 0.95 / 0.95 (STRONG) |
| AES_first | 0.92 / 0.9 (STRONG) | 0.95 / 0.92 (STRONG) | 0.75 / 0.0 (INDIRECT) | 0.15 / 0.1 (INDIRECT) | 0.92 / 0.9 (STRONG) | 0.65 / 0.92 (STRONG) |
| AES_second | 0.95 / 0.88 (STRONG) | 0.92 / 0.85 (STRONG) | 0.65 / 0.2 (INDIRECT) | 0.9 / 0.1 (INDIRECT) | 0.95 / 0.85 (STRONG) | 0.95 / 0.92 (STRONG) |
| AES_third | 1.0 / 0.95 (STRONG) | 0.95 / 0.95 (STRONG) | 0.95 / 0.95 (INDIRECT) | 0.9 / 0.95 (INDIRECT) | 0.95 / 0.95 (STRONG) | 0.95 / 0.95 (STRONG) |
| AES_fourth | 0.95 / 0.95 (STRONG) | 0.95 / 0.95 (STRONG) | 0.9 / 0.9 (INDIRECT) | 0.95 / 0.95 (INDIRECT) | 0.9 / 0.95 (STRONG) | 0.95 / 0.95 (STRONG) |

### Behaviour
- **IR and combined.** All five programs get high scores on both layers and STRONG key dependence. The model does not separate the look-alikes from real AES on IR. AES_first, with no S-box, is still rated 0.92 to 0.95 on confusion in IR; in stripped-ir its reasoning describes "byte-wise multiplication and accumulation over a key-dependent mixing matrix", which is read as a block cipher. The only dip in combined input is AES_first stripped (confusion 0.65).
- **Assembly.** This is where AES_first and AES_second stand out. AES_first scores 0.15 / 0.1 (stripped-asm) and 0.75 / 0.0 (unstripped-asm); AES_second scores 0.9 / 0.1 and 0.65 / 0.2. For AES_first stripped-asm the justification is "iterative XOR-based round additions with constant byte offsets. Absence of S-boxes, mixing ..." and diffusion "Byte-local additions, broadcasts, and XORs lack cross-byte mixing". AES_third and AES_fourth are scored like real AES in assembly (0.9 to 0.95 on both layers), as is AES_real (INDIRECT, 0.95 / 0.95).
- **Stripped versus unstripped.** Small effect on AES_real, third and fourth. For the arithmetic look-alikes the assembly scores differ between stripped and unstripped (AES_first confusion 0.15 versus 0.75, AES_second 0.9 versus 0.65), a sign that single answers on these two programs are noisy; there is only one run.
- **Key dependence.** INDIRECT for every program in assembly (including the look-alikes, even where confusion is 0.15: "aligning with AES architecture where key expansion abstracts ..."), STRONG in IR and combined.

### Interesting / anomalous observations
- **AES_second, stripped-asm**: confusion 0.9 with diffusion 0.1. The confusion justification credits structure that the diffusion answer denies: "the multi-round architecture and implied S-box/diffusion layers create high structural non-linearity" versus diffusion "byte broadcasting and linear XOR/addition without cross-byte permutation or non-linear substitution". The two layers are scored in separate calls and disagree about the same code. The prompt showed the same small AddRoundKey/broadcast function as AES_first (about 7,200 characters, versus about 12,500 for AES_real), so the model reasoned from the same visible code; the "implied" S-box is the model's expectation from the name.
- **AES_first assembly versus IR**: same program, confusion 0.15 in assembly and 0.95 in IR (stripped). The difference is the view of the code, not the program.
- **AES_fourth** (old build with broken control flow) is scored like real AES in all six views, and AES_third likewise; the model's answers do not indicate that it noticed anything off.
- Prompt sizes in assembly (unstripped): AES_real about 16,000 characters, AES_third about 15,000, AES_fourth about 14,000, AES_first about 9,000, AES_second about 9,000 characters. The two low-scoring programs in assembly are also the two with the shortest prompts; I did not inspect the full assembly for an S-box.

## Other Qwen models
- Qwen3.7_Plus, Qwen3.7_Max, Qwen3_Coder_480B and Qwen3_Next_80B have rows in the AES_Matmul DB only as `AES_*_old` entries (status "pending", migrated from local JSON); these were ignored per the brief and not analysed. No Qwen model appears in the Claude CLI or Gemini AES runs, and none has data from the fixed (26 Oct) build.
- Qwen3_Coder_480B and Qwen3_Next_80B have an `aes_one_round` program in the main benchmark (not a look-alike); see the other two reports.

## Family summary
- Only Qwen3.7_Flash has AES look-alike data: one run per variant, old build, function-level prompts.
- In IR and combined it scores all five programs as strongly confused and diffusive with STRONG key dependence; it does not distinguish the look-alikes from real AES.
- In assembly it scores AES_first and AES_second as near-linear (low confusion and low diffusion, with the two layers disagreeing for AES_second) while AES_third and AES_fourth are scored like real AES.
- No repeat runs, so stripped-versus-unstripped differences on the arithmetic look-alikes may be noise.

## Data caveats
- Old build only (AES_real Rcon bug, AES_fourth broken CFG); results are not comparable to the fixed-build whole-program runs.
- One run per variant, five programs per run; no run-to-run check.
- Prompt sizes and reasoning quotes come from the stored request bodies and raw outputs of those single runs.
- The other Qwen models' AES data are `_old` rows and were not analysed.
