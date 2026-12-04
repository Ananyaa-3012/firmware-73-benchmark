# NVIDIA Nemotron models: run-to-run consistency

Canonical runs 1 to 5 exist for Nano 30B, Super 120B and Ultra 550B in all six variants (a few programs missing in some Super runs, see caveats). Nano 9B has no repeat runs. Run numbers here are the canonical slot numbers; each slot is stitched from several launches (the db keeps the launch id per result). Extra runs numbered above 5 exist as small partial leftovers and are ignored. No ground truth exists; consistency is the only thing assessed.

## NVIDIA_Nemotron_Nano_9B
One partial run only (15 programs, unstripped-ir, genA, June file launch) plus two programs in a second slot. No consistency analysis possible.

## NVIDIA_Nemotron_Nano_30B

**What each run was made of**
- Runs 1 differ from runs 2 to 5 in input size for two variants: unstripped-asm and combined-unstripped run 1 used prompts about ten times larger than later runs (whole-binary assembly, median about 215k and 263k characters versus about 11k and 36k). Other variants' run 1 were a bit larger as well (combined-stripped, stripped-asm) before settling.
- unstripped-ir run 1 is stitched from a June file launch (genA) for 18 programs; run 2 for 10 programs. Runs 3 to 5 are pure genB.
- Late slots (runs 4 and 5) contain a few programs from genC launches (a handful per variant, up to 14 in stripped-asm run 5).
- Providers rotate per call among Novita, Crusoe, Nebius, DeepInfra within every run, so provider changes do not line up with run boundaries.
- A small number of requests in runs 4 and 5 carry max_tokens 16000; most carry none.

**What changed between runs**
- Group averages are flat across runs 1 to 5: block, stream, hash and other code sit at high scores in every variant. The model is stable at the class level.
- Per program, answers still flip a bit: chacha20 and salsa20 stay about 0.9 in every run. sha1 stripped-asm over runs 1 to 5 reads confusion 0.96, 0.6, 0.75, 0.2, 0.95 and diffusion 0.96, 0.55, 0.4, 0.78, 0.3 on prompts that were identical in runs 2 to 5, so that is genuine variability. crc32 stripped-asm confusion 0.95, 0.9, 0.45, 0.93, 0.55 likewise.
- Identical-prompt flips of diffusion between near 0 and high are rare for this model; only four program and variant cases show it (statemate stripped-ir, sha1 combined-stripped, tea stripped-asm, sha1 unstripped-asm).
- firmware_bitxor_verse1 unstripped-ir confusion over runs 1 to 5: 0.1, 0.1, 0.75, 0.12, 0.85 with identical prompts from run 2, a genuine flip.
- tea and redpike2 (excluded): run 1 gives 0.92 to 0.97 because the prompt held the cipher; runs 2 to 5 give 0.0 because the cipher code was folded away. This is an input change, not model variability.

**Verdict:** mostly stable and mostly uninformative (everything high). Run-to-run changes visible in group averages track input size only in the big run 1 variants; elsewhere differences are model noise.

## NVIDIA_Nemotron_Super_120B

**What each run was made of**
- Runs 1 to 4 of the four single-layer variants (unstripped-ir, stripped-ir, unstripped-asm, stripped-asm) are mostly built from the old genA prompts (identical request for the same program across runs 1 to 4, for example md5sum unstripped-ir 5246 characters and sha1 unstripped-ir 64515 characters in all four), all through provider DigitalOcean.
- Run 5 is different. For these variants it contains a large share of genB prompts (a large share of programs in every one of these variants) routed through DeepInfra, with max_tokens 40000 in the request. genB prompts are smaller in assembly (median about 21k to 25k characters versus 43k to 52k) and in other programs the whole program rather than a wrapper (md5sum unstripped-ir 28159 characters versus 5246 for runs 1 to 4). So run 5 is a different input mix, a different provider and an explicit token cap.
- combined variants: runs 1 and 2 used genB with DeepInfra (run 1 mixed with DigitalOcean); runs 3 to 5 used genC with provider DekaLLM (all requests carry max_tokens 40000). Run 1 also had a larger median prompt.
- Reasoning on, temperature 0.2 everywhere.

**What changed between runs**
- Input-driven change (artefact): md5sum unstripped-ir diffusion over runs 1 to 5 is 0.15, 0.0, 0.0, 0.0, 1.0. Runs 1 to 4 saw only a wrapper ("equality tests ... minimal bit spreading"); run 5 saw the whole program ("MD5 compression function ... Strong avalanche-like diffusion"). Group-average scores for the non-block class in unstripped-ir jump in run 5 for the same reason.
- crc32 unstripped-ir: diffusion 0.0 in all five runs; the wrapper prompt did not change in run 5.
- stripped-ir has the strongest diffusion instability: the number of block ciphers with diffusion 0.0 is highest in run 4 (12, against 6 in run 5), although, runs 1 to 4 used the same prompts.
- Single-run diffusion collapses on identical prompts (model behaviour, not input). Examples, same prompt, other runs high: RC2 unstripped-ir run 4 (0.0; runs 2, 3, 5 give 0.85, 0.9, 0.95); a51 unstripped-ir run 4 (0.0 against 0.85 in the other runs); gost2 unstripped-ir run 5 (0.0 against 0.9, 0.85, 0.88); simon128_128 unstripped-ir run 4 (0.0 against 0.88, 0.92, 0.88); chacha20 stripped-ir run 4 shows the opposite (0.9 while runs 1 to 3 give 0.0); in combined-stripped (genC, DekaLLM) salsa20 run 5 gives 0.0 while runs 3 and 4 give 0.9 and 0.95, and RC2 runs 3 and 4 give 0.0 while run 5 gives 0.92. The wording is stereotyped: "Input is XORed with itself, destroying all information" (RC2), "input parameters do not influence computation or output" (gost2), "input bits do not affect output bits" (a51), "The function always returns 0" (chacha20 stripped-ir run 3). The confusion layer of the same answers stays high, for example gost2 run 5 confusion 0.9.
- A count of identical-prompt groups where one run is 0.1 or lower and another 0.7 or higher shows the pattern for Super in many dozens of program and variant cases, for Ultra in about a dozen and for Nano 30B in four. So this is a Super trait.
- Key dependence labels also wander: salsa20 unstripped-ir over runs 1 to 5 reads NONE, INDERECT (typo), INDIRECT, STRONG and NONE (five different values over five runs). Typos and empty labels occur only in Super's output.
- Confusion score flips with identical prompts: kn_cipher stripped-asm 0.1, 0.25, 0.0, 0.55, 0.0; md5sum stripped-asm 0.25, 0.85, 0.65, 0.9, 0.15.
- tea and redpike2 (excluded): combined-stripped runs 1 and 2 give 0.0, runs 3 to 5 give about 0.85 once the genC prompts include the cipher.

**Verdict:** the least consistent model of the family. Two sources overlap: an input change at run 5 (and between combined runs 2 and 3), and spontaneous diffusion 0.0 collapses on unchanged prompts, which are model variability.

## NVIDIA_Nemotron_Ultra_550B

**What each run was made of**
- Run 1 comes from the early launches 652 to 656 (genB), with large prompts for unstripped-asm and combined-unstripped (median about 164k and 213k characters); runs 2 to 5 use prompts roughly an order of magnitude smaller in those variants. unstripped-ir run 1 and 2 also carry 24 programs each from earlier launches (a June file launch for run 1, run:739 for run 2, genA).
- Providers rotate per call among BaseTen, Venice, DeepInfra (and Together in run 1 only). Every call is a different provider draw, so providers are mixed within each run.
- No max_tokens in any request.

**What changed between runs**
- Class-level averages are almost identical across runs 1 to 5 in every variant, with the asm variants lower for block-cipher confusion in all five runs. This is the steadiest model of the family.
- Run 1 to later run input shrinkage in asm and combined-unstripped did not shift averages noticeably.
- Per-program flips on identical prompts: diffusion of crc32 stripped-ir over runs 2 to 5 is 0.85, 0.05, 0.0, 0.9 (provider is BaseTen in three of the four); crc32 unstripped-asm 0.85, 0.0, 0.1, 0.15; st stripped-asm 0.0, 0.85, 0.85, 0.05; camellia unstripped-asm 0.9, 0.1, 0.1, 0.15. firmware_rc4_encrypt_verse1 unstripped-ir diffusion over runs 1 to 5: 0.55, 0.55, 0.72, 0.15, 0.0, and in stripped-asm about zero in four runs. These flips do not follow a provider (the same provider gave both values) so they are model variability.
- Larger-scale flips such as simon128_128 stripped-asm confusion 0.35, 0.65, 0.25, 0.25, 0.5 occur in the assembly variants.
- tea and redpike2 (excluded): about 0.05 / 0.0 in every run.

**Verdict:** consistent at group level; per-program disagreement concentrated in checksum, state-machine and numerical programs and the assembly variants.

## Family summary
- Ultra is consistent at class level across five runs; Nano 30B is consistent because it scores everything high; Super is not consistent.
- Super's run 5 (genB mix, DeepInfra, max_tokens 40000) differs from runs 1 to 4 (genA wrapper-style prompts, DigitalOcean), so some of its change is input-driven (md5sum unstripped-ir 0.0 in four runs, 1.0 in run 5).
- Super also collapses to diffusion 0.0 in single runs on unchanged prompts (RC2, a51, gost2, simon128_128), always with stereotyped "input does not affect output" reasoning, while confusion stays high.
- Nano 30B and Ultra rarely collapse on unchanged prompts (four and about a dozen cases).
- tea and redpike2 changes between runs are prompt changes, not model changes.

## Data caveats
- Run slots are stitched from several launches; I inferred input generation from the db label, which is based on launch time.
- Super is missing a few programs in the combined runs and a few in genC-based runs; Nano 30B combined-stripped run 5 lacks one program.
- Extra runs above 5 are partial and ignored.
- Provider is not recorded for the June file launches.
- I counted flips from request-hash matches in the db; they only cover results with a stored request body. Counts of flip cases are given as words, not as statistics.
- Not checked: whether provider quantisation differs between OpenRouter providers.
