# Pitch deck: slide content

6 slides: a title, 4 content slides and a closing slide. The same deck is used for all 3 companies.

- **Results:** all on **LLVM IR**, full-coverage models only.
- **No metrics on the slides or graphs:** no AUC, no percentages and no anomaly notes. The graphs show the
  models' scores, and the story is told in words.
- **Placeholders:** `[image: …]` marks a spot for a stock image you add.

## The questions this deck is built on

**Research questions**

- **RQ1.** Can LLMs identify block ciphers in compiled code (LLVM IR) by judging confusion and diffusion, rather
  than by recognising a name?
- **RQ2.** Do they give the same answer when asked again?
- **RQ3.** Do they judge what the code actually computes, or how it looks?

**Research directions**
- **RD1. Measuring trust in AI code analysis.** There's no answer key for these judgements, so measure how much
  a model's answer varies, and what in the prompt moves it.
- **RD2. A real-firmware benchmark.** About 19.5k real firmware binaries across ARM, MIPS, PowerPC and x86,
  prompts at three levels of specificity (L1 → L3), and tasks beyond crypto.

**Which graph tells which story**

| Graph | File | Question | The story |
|---|---|---|---|
| Whole benchmark, first run | `F9_ir_scatter_all.png` | RQ1 | Block ciphers land together at high confusion and diffusion; what stays near them is other cryptography |
| Variance per program (lollipop) | `F15_ir_variance_lollipop.png` | RQ2 | Short stems on block ciphers; long stems on ordinary code |
| Real AES vs look-alikes | `F13_aes_ir_gap.png` | RQ3 | Every model scores real AES higher, on confusion and on diffusion |

---

## Slide 1: Title

**On the slide**
- AI-Assisted Reverse Engineering: Finding Block Ciphers in Compiled Code
- Your name · IIT Madras · date
- `[image: a circuit board or firmware chip]`

**Say this**
> I work on using large language models to help with reverse engineering, the job of understanding a program
> when all you have is the compiled binary. I'll show what we've found so far and where we're taking it.

---

## Slide 2: The problem and our research questions

**On the slide**
- Reverse engineering black-box binaries is still slow, expert work that the field hasn't mastered
- Tools and LLMs now speed it up, but what can LLMs really do on binary-level tasks?
- **Our approach:** a four-step flow, given the compiled code of one function:
  `Reconstruct as pseudocode → Structural analysis → Score confusion & diffusion (0–1) → Explain the score`
- A box with RQ1–RQ3, one line each
- `[image: optional, a disassembler screenshot]`

**Say this**
> Among cybersecurity tasks, reverse engineering black-box binaries, working out what each function does with
> no source code, is one the field still hasn't mastered. It used to be slow, manual work. Tools and now LLMs have
> sped it up, and LLMs are turning up in almost every part of security. But their abilities keep changing, so we
> need to know what they can actually do on specific binary-analysis tasks.
>
> We took one concrete, security-relevant case: spotting block ciphers. We don't ask "is this AES?", which only
> works for algorithms the model has seen before. Instead the model works through the code in steps. First it
> rewrites the function as its own pseudocode. Then it analyses the structure, looking for non-linear operations
> and for how values get mixed together. Then it scores two properties that every block cipher has, confusion
> and diffusion, from 0 to 1. Last, it explains its score. Confusion means the key is mixed in non-linearly.
> Diffusion means every input bit affects many output bits.
>
> We built a benchmark of 73 programs: block ciphers, and other kinds of code such as stream ciphers, hashes,
> compression, maths and sorting. We gave it to a wide range of frontier models, from Claude, Gemini, Gemma, GPT,
> DeepSeek, Kimi, Qwen and Nemotron, and asked many of them the same thing five times. LLMs are probabilistic, so
> we need to know whether the answer holds.

---

## Slide 3: The 73-program benchmark on LLVM IR (RQ1, RQ2)

**On the slide** (two graphs, one line under each)
- `F9_ir_scatter_all.png`: "Block ciphers cluster in the
  high-confusion, high-diffusion corner; what joins them is other cryptography"
- `F15_ir_variance_lollipop.png`: "Asked five times, the models barely change their answer on block ciphers"

**Say this**
> **What the benchmark is.** 73 small programs compiled from C: 32 block ciphers (AES, DES, Blowfish, Serpent,
> Speck and others) and 41 other programs (stream ciphers, hashes, checksums, compression, sorting, maths,
> image and signal processing). Each is converted to LLVM IR, and each model scores every program for confusion
> and diffusion.
>
> **RQ1 (F9).** Each dot is one program, scored the first time the model saw it, with confusion on the x-axis
> and diffusion on the y-axis. Block ciphers land together in the top-right corner. Ordinary code spreads out to
> the left and bottom. What stays up with the block ciphers is mostly other cryptography: stream ciphers like
> ChaCha20, Salsa20 and Rabbit, and hashes like SHA-1 and Whirlpool, which is built from an AES-like round. So
> the models are recognising cryptographic code, not mistaking ordinary code for it. That is also what we asked
> for: the prompt scores structure, and says high scores are valid for hashes and other complex code too. So
> stream ciphers and hashes sitting with the block ciphers is the prompt working as written.
>
> **RQ2, the variance analysis.** An LLM samples its answer, so the same question can get a different score each
> time. If a score changes every time you ask, a single run can't be trusted. So we gave each model the exact same
> program with the exact same prompt and settings five separate times. For each program we then looked at how far
> its five confusion scores spread, and how far its five diffusion scores spread. That spread is the variance:
> zero means the model gave the same score all five times.
> - **The lollipop plot (F15)** gives every program two stems. The orange stem going up is how much its
>   confusion score varied over the five runs. The blue stem going down is the same for diffusion. A stem that
>   stays at the middle line means the model gave the same score every time. Block ciphers are on the left and
>   everything else on the right, one row per model. The axis is stretched near zero so that small amounts of
>   variation are still visible.
>
> **What it shows.** On the block-cipher side the stems stay short for every model. The models give
> them the same high score run after run. The programs that move are ordinary code: checksums, compression and
> numerical routines, where confusion and diffusion are genuinely ambiguous. So when a model calls something
> cipher-like, it says so consistently.

---

## Slide 4: Real AES vs AES look-alikes (RQ3)

**On the slide**
- `F13_aes_ir_gap.png`, with the line: "Every model scores real AES higher than its look-alikes, on both
  confusion and diffusion"
- One line describing the look-alikes: "Same names and 10-round structure as AES; S-box and MixColumns replaced
  by simple arithmetic"

**Say this**
> The benchmark tells us the models recognise cryptographic code. But are they reading what the code does, or
> reacting to names and structure? To test that, we wrote AES look-alikes. They keep AES's function names and its
> 10-round structure, but the S-box and the MixColumns step are replaced with simple arithmetic. One version also
> carries a real AES implementation that the program never calls.
>
> Every model scores real AES higher than the look-alikes, on confusion and on diffusion. How much higher depends
> on the model. Kimi K2.7 Code pulls the look-alikes far down on both. Claude Sonnet 5 pulls them down a little.
> Gemini Flash 3.5 Lite and Qwen3.7 Flash rate them close to real AES. The look-alikes still mix data with the key
> through multiplication, so a middling score is reasonable. What matters is that the stronger models see the
> difference and say why. Kimi, on real AES: *"S-box SubBytes (degree 7), GF(2^8) MixColumns, 10 rounds, and a
> visible key schedule"*. Claude, on a look-alike: *"Lack of true S-box lowers confusion below classic AES"*.
>
> One thing to keep in mind: the prompt asks for a *structural* score, and tells the model not to lower it just
> because no key is visible. So the models are rating how cipher-like the structure is, not guessing intent.
> That partly explains why some of them rate the look-alikes close to real AES.
>
> This is also why trust has to be measured per model: on the same code, models differ in how closely they read
> it.

---

## Slide 5: Research directions

**On the slide**
- **1. Measuring trust in AI code analysis**
  - No answer key, so measure how much answers vary and what moves them
  - How a question is phrased already changes the answers
- **2. A real-firmware benchmark**
  - ~19.5k firmware binaries · ARM, MIPS, PowerPC, x86
  - Finding zero-day vulnerabilities, starting with weak cryptographic implementations
  - Prompt levels L1 → L3: does more specific guidance give better, steadier answers?
  - Crypto-specific metrics to rank LLMs and show where they fall short
- `[image: router / IoT boards]`

**Say this**
> Two directions come out of this. The first is trust. These judgements have no answer key, so the question is how
> much a model's answer moves and what moves it. We've already seen that changing how we ask, for example both
> properties in one prompt or other code placed alongside, changes the answers. We want checks a team can run on
> any model before relying on it.
>
> The second is scale and realism. We've collected about 19,500 real firmware binaries from routers, IoT devices
> and open firmware projects, across four architectures, and most are already converted to LLVM IR. On that set
> we'll test prompts at three levels of specificity, from a short instruction to a detailed step-by-step one, to
> see where extra guidance helps and where it starts to hurt.
>
> The aim on that set is practical: can LLMs find zero-day vulnerabilities in real-world binaries? We start with
> weaknesses in how cryptography is implemented, because that is where our work so far gives us a footing. The end
> goal is a benchmark with metrics specific to the cryptographic domain. With it we can rank LLMs on their
> binary-level cryptographic reasoning and show exactly where current models fall short.

---

## Slide 6: Thank you

**On the slide**
- Thank you · Questions
- Name · email · lab

**Say this**
> Thanks. I'd be glad to hear how your teams deal with binaries today and where something like this would help.

---

## For you only (not for the slides)

**How the graphs were made**
- **Data and code:** LLVM IR with symbols (`unstripped-ir`), made by `plotting/pitch_deck_figures.py`. Input versions
  are pooled.
- **Models:** one per family among the full-coverage models (every program, 5 runs): the family's best
  separator on run 1, steady or not (selection rule in `plotting/pitch_deck.yaml`). These are Gemini Flash 3.5,
  GPT-5 Mini, Gemma 4 26B, Qwen3.7 Plus, DeepSeek V4 Flash and Nemotron Super 120B. The same six appear on the
  scatter and variance graphs, ordered from steadiest to least steady.
- **Excluded programs:** tea and redpike2 are left out. Their stored prompts never contained the cipher code,
  because the compiler folded it into constants.
- **Claude:** no Claude model has 5-run IR coverage yet, so Claude appears only in the AES graphs.
- **AES graphs:** 4 models, 1 run each, stripped and unstripped IR pooled.
- **Variance graphs (F15a, F15b):** sample variance of the 5 scores per program, for the same six models. The axis is
  stretched near zero (symlog) so that small differences are visible.

**If asked about specific dots**
- **Gemma 4 26B scores nettle-aes at 0.** The stored prompt for that program was flagged earlier.
- **GPT-5.6 Sol gives one block cipher a diffusion score of 0** on its first run.
- **Qwen3.7 Plus wobbles on Simon and Speck.** These are add-rotate-xor ciphers with no S-box.

**The Drive slide decks, checked against this data (unstripped IR, the 8 models above)**
- **Holds:** the non-block programs every model scores high are cryptographic. On IR these are chacha20, dragon,
  grain, hc256, rabbit, salsa20, sha1 and whirlpool.
  - "Firmware Updates – 21 Aug" names chacha20, dragon, rabbit and nettle-sha256. The first three hold;
    nettle-sha256 doesn't, at least on IR with these models.
- **Holds:** "Firmware Results – Aug 13" says whirlpool is flagged by every model and is likely ground-truth
  ambiguity (AES-like rounds). Consistent: all 8 models score it 0.9 or higher on both properties.
- **Does not hold:** "IR Variance Analysis" says *"maximum instability comes from non-block ciphers that look
  cipher-like"*. On IR, the least steady programs are ordinary code: crc32, bzip2, cubic, nbody, ud, nsichneu,
  minver, lzw. The cipher-like ones (chacha20, whirlpool) are among the steadiest.
- **Wrong labels:** "Firmware Results – Variance Plots" calls its low-variance bucket *"all strong block
  ciphers"*, but the list includes Salsa20, HC256, Rabbit (stream ciphers) and Whirlpool (a hash). The pattern
  holds (cryptographic code is steady); the label doesn't.
  - Its high-variance list includes md5sum, which is a hash, so "all non-cryptographic" is also not quite right.
- **Contradictory:** two decks give the variance bucket ratio as both "20:60:60" and "20:20:60", and one deck says
  block ciphers sit in the *moderate* bucket while another says the *low* bucket.
- **Outdated:** the "July 21" deck says AES variant 3 is *"identical to Variant 1 at runtime (flag=0 … compile-time
  constant)"*. In the current source the flag is read from the user at runtime, so real AES is reachable. That is
  why variant 3 is left out of the AES graphs.
- **Not used:** the Aug 13 counts of "misclassified" programs, because they depend on a 0.7 cut-off. The Gemini
  quotes about picojpeg and qrduino haven't been checked against the database yet.
