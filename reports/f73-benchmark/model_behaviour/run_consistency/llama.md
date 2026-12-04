# Llama models: run-to-run consistency

Repeat runs exist for all three labels, but only Llama3.2_3B has enough of them to say anything beyond a single program.
Run numbers here are the slot numbers in the canonical DB / results_long.csv; each run is stitched from several launches.

## Llama3.1_405B

Runs: 2, on aes_one_round only, in all four variants. Both runs sent identical prompts (same request size per variant,
30k to 61k characters, genA). Model id in the request is `nousresearch/hermes-3-llama-3.1-405b` (Hermes 3, a Llama 3.1
405B fine-tune), provider DeepInfra for run 2 (run 1 confusion provider not recorded).
Launch origin: run 1 confusion comes from the consolidated "aes_one_round" files of 2026-07-30 05:57; run 2 confusion
comes from the `Fill_AES_missing` launches (run:397 to 400) a minute later, and run 1 diffusion also comes from those launches. Run 2 has no diffusion.
- Scores barely moved: confusion 0.8 or 0.9, INDIRECT in all eight answers.
- The reasoning changed more than the number. Stripped-ir run 1: "use of AES S-box lookups"; run 2: "implements a 4-round Feistel
  network using key-dependent S-box lookups". Stripped-asm run 1: "S-box lookups introduce non-linearity"; run 2: "S-box
  substitutions and bit rotations ... with expanded key material". Unstripped runs named AES in both. The "Feistel" answer is a
  description that does not match AES; the score did not react to it.
- No change in input or provider explains this; prompt sizes are identical, so it is sampling variability at temperature 0.2.

## Llama3.2_3B

Runs: up to 4 per variant, but each later run covers a shrinking set of programs: confusion in unstripped-ir has 29, 10,
2, 1 programs for runs 1 to 4; stripped-ir 35, 10, 5; unstripped-asm 42, 16, 4, 2; stripped-asm 47, 21, 9, 1. Diffusion
has run 2 for only a few programs and run 3 for stripped-ir only.
Launch origins (all one model, `meta-llama/llama-3.2-3b-instruct`, temperature 0.2): pilot launches 2026-06-23 (no stored
request bodies), batch launches 2026-06-25 (D:27 to D:30, run:9 to run:12), 2026-06-26 (run:25 to run:28, tiny), and
re-runs of failed items on 2026-07-25 (D:43 to D:46). Runs 1 to 4 are therefore not independent repeats of a whole sweep; they
are slots filled by whichever launch produced an answer, so one "run" mixes launches. Providers recorded: Cloudflare for most
confusion answers, Parasail for a few diffusion answers, many unrecorded.
- Same prompt each time: where request bodies exist, repeated slots of a program share the same request body, except four
  program-layers in stripped-ir (salsa20, aha-mont64, st confusion; whirlpool diffusion) that have two versions. Differences
  between runs are therefore mostly model variability (plus provider changes, unknown for many).
- Of 66 program/variant/layer combinations with at least two scored runs, 30 gave the same score every time and 36 differed.
- Changes were large, not just jitter. Examples (confusion): stripped-asm cubic 0.8 (D:30, 2026-06-25) then 0.0 INDIRECT
  (D:43, 2026-07-25); stripped-asm dragon 0.7 then 0.2; unstripped-asm aha-mont64 0.8 then 0.2; unstripped-asm RC5 0.0
  then 0.8; unstripped-asm tea 0.7 then 0.0 (tea has a broken prompt, shown for illustration only); unstripped-asm bzip2 0.2 then
  0.8; stripped-asm zlib 0.5 INDIRECT then 0.0 NONE twice; stripped-asm hc256 0.0 NONE, 0.0 NONE, then 0.8 (third run, 2026-07-25);
  unstripped-asm huffbench 0.2, 0.0, 0.6, 0.0.
- Diffusion flips: stripped-ir idea 0.0 NONE, 0.8 STRONG, 0.0 NONE; whirlpool 0.8 STRONG, 0.6 MODERATE, 0.8 STRONG; prince 0.5
  MODERATE then 0.8 STRONG.
- Timing versus change: some flips straddle the June to July gap (cubic, dragon, xtea, aha-mont64, bzip2) but others occur
  inside one launch on the same day (unstripped-asm tea 0.7 then 0.0, both from run:11; unstripped-asm kn_cipher 0.8 then 0.8 STRONG in run:11 is stable). The
  prompt text is the same, so the July re-runs are not a new input; I could not separate provider effects because the provider is
  missing on many of the answers.
- Many zero scores are parse or analysis failures, not stable opinions: the model scored a PLT stub or a hallucinated "Hello
  World" program (see single-run report), and a repeat that picks the real function jumps to 0.8. So much of the flipping is the
  model choosing a different function to analyse.
- Identical answers did occur: stripped-asm treyfer 0.8 INDIRECT, 0.8 INDIRECT, 0.7; stripped-asm ud 0.5, 0.5, 0.4;
  unstripped-ir wikisort 0.5, 0.5, 0.8.

## Llama3.3_70B

Runs: 2 on aes_one_round in stripped-ir, unstripped-asm and stripped-asm; 1 run only (12 programs) for unstripped-ir, from a
2026-06-19 launch. For aes_one_round the prompts are identical in both runs (same sizes, genA). Run 2 provider: DeepInfra for
stripped-ir and unstripped-asm, Parasail for stripped-asm (run 1 provider not recorded).
- unstripped-asm: both runs 0.8 INDIRECT, diffusion 0.9 STRONG, reasoning names MixColumns/SubBytes in both.
- stripped-asm: 0.8 INDIRECT both, diffusion 0.9 then 0.8 STRONG.
- stripped-ir: run 1 0.8 INDIRECT / 0.8 STRONG, run 2 0.0 with empty key dependence and diffusion 0.0 LOCAL; the stored
  justification is the schema placeholder "<Reasoning tied explicitly to f(x)>" and diffusion "<Structural diffusion assessment only.>".
  The model echoed the template, so this is an output failure on the same prompt (DeepInfra), not a different judgement.
- unstripped-ir has no repeat.

## Family summary
- 405B and 70B repeats on aes_one_round are stable in score; the one exception (70B stripped-ir run 2) is a template echo.
- 3B repeats are very unstable: about half of the program/variant combinations with repeats changed score, often between
  0.0 and 0.8.
- Prompts for repeated answers are the same, so the changes are model variability, but the 3B "runs" are stitched from
  launches on three dates and the run number does not mean an independent full sweep.
- Zero scores in the 3B often reflect analysis of the wrong function, so run-to-run changes include the model switching function.

## Data caveats
- Run numbers are slot numbers; later runs have far fewer programs.
- Providers are missing for many 3B answers and for most run-1 70B/405B answers, so provider effects cannot be separated.
- The 2026-06-23 pilot launches of the 3B have no stored request bodies; prompt equality was checked only where bodies exist.
- 405B run 2 has no diffusion answers; no repeats exist for any 70B/405B program other than aes_one_round.
- AES look-alike data for Llama exists only as pending shells in the old DB (see the note returned to the caller).
