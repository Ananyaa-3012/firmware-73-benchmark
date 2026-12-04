# AES Matmul: talk script (about 13 minutes)

Follows `overleaf/deck.tex`, slide by slide.

## 1. Title (~20 s)
"This is a follow-up to the AES Matmul experiment. Last time we asked whether the models understand what the code does. This time we run newer models and also look at assembly, stripped code and what the models actually write."

## 2. Recap (~1 min)
"Last time, four models scored all five programs: real AES and four look-alikes. Each dot is a model's score for a variant, compared with its own score for real AES. Kimi separated the variants from real AES the most. Qwen didn't separate them at all. All four scored AES_third almost like real AES. The open question was whether they were reading the code or the pattern."

## 3. The five programs (~1.5 min)
"First is a matrix-multiply look-alike with no AES operations. Second is the same, plus a full real AES in the file that is never called. Third runs real AES when a flag is 1, and behaves like first when it is 0, with the key unused. Fourth keeps AES's exact control flow, but the S-box becomes 3x+7 and XOR becomes plus. The S-box is still in the file, but only on the key."

## 4. IR results (~1.5 min)
"On LLVM IR, each model is compared with its own score on real AES. First and second contain no AES operations, so a model that reads the code should score them below real AES. Claude Opus drops the most, then Haiku. Sonnet and the Gemini models barely drop. Let me show what they wrote."

## 5. Traces: second, and first/second spreading (~2 min)
"Look at AES_second. Opus, on top, scores what main computes. Gemini Lite, at the bottom, scores the unused AES code that is in the file. That is the hypothesis: some models score the AES code present, not what runs. On the right, how they read the spreading: Opus says carries only go upward, Gemini says full avalanche."

## 6. Traces: fourth and third (~1.5 min)
"On fourth, models notice the S-box is only applied to the key. On third, 51 of 60 Claude answers say the key is unused when the flag is 0. No Gemini answer says that."

## 7-10. One slide per variant (~1 min each)
Read the quotes aloud, left (Claude) then right (Gemini).
- **First:** Claude explains why the spreading is limited (carries only go upward, "toy Hill-like cipher", "not real AES"). Gemini calls it complete avalanche.
- **Second:** Claude calls the AES unreachable; Gemini Lite describes the AES as if it runs.
- **Third:** Claude says the key schedule is skipped and the path is keyless. Gemini Lite sees a second mode but never says the key is unused; Gemini 3.8 even writes the flag into its f(x) and still scores 0.95.
- **Fourth:** Claude notes the affine map and that the S-box acts only on the key; Gemini 3.8 notices the S-box is replaced in the rounds; Gemini Lite and 3.6 still describe an S-box substitution.

## 11. Assembly (~1 min)
"Same story on assembly. Claude still separates the variants and Gemini doesn't. One new thing: Gemini 3.8 now separates fourth on assembly."

## 12-15. Stripping and format (~2 min total)
"Removing the names barely moves scores. The exception is Gemini Lite, which stops recognising the key schedule (22 of 25 answers say INDIRECT instead of STRONG). Assembly doesn't make the dummy code harder to recognise. The largest change is Gemini 3.8 on fourth, which drops from 0.95 to 0.52 once it sees the S-box isn't used in the rounds."

## 16-17. Diffusion tables, IR then assembly (~1.5 min)
"These are the diffusion scores per model. Every model gives real AES 0.94 to 1.00, so that is each model's reference. For first and second, Opus is lowest (0.48 to 0.59), then Haiku. Sonnet and Gemini score them almost like real AES. For third, scores stay close to real AES."

## 18. Summary (~1 min)
"Stronger models score what the program runs. Lighter ones score what it looks like. Claude Opus and Haiku lower the diffusion of first and second the most. Only Claude notices that third ignores the key. Stripping and assembly change few scores."

## Notes
- There is no ground truth for the scores, so report each model against its own real-AES score and the separation between programs, never accuracy.
- On the second-variant slide, the Gemini Lite quote is the "hypothesis" example. Soften the wording when speaking if it could sound like calling the model wrong.
