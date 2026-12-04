# Experimental errors to fix

This lists every error or inconsistency found in the firmware-73 benchmark and the AES look-alike experiment that makes the results hard to compare. It comes from the 25 family reports, the shared brief, earlier findings in this session, and a spot-check of the canonical database (`f73.db`).

Notes on reading it: scores have no ground truth, so these are input and setup faults, not "wrong answers". "Verified" means I checked it in the database myself. "From reports only" means I did not re-check it.

## Fix these first

1. Duplicated prompts in the genB inputs: zlib is SHA-256, and RC2/RC5/RC6 are one RC5 prompt (see E1, E2).
2. Prompts that show the wrong code: harness-only, hex helper, compiler stubs, missing callee bodies (see E3, E4, E5, E6).
3. A model's "run 1..5" are stitched from different launches, input generations and prompt versions (see E12, E13).
4. Swing and spread are compared across models that saw different inputs, so the comparison is unfair (see E42).
5. The old AES build is invalid as a baseline: Rcon bug, broken AES_fourth control flow, and an old AES_real whose `main` never calls AES (see E30, E31, E32).
6. The AES plot mixes old-setup and new-setup models and shows two similar Gemini Flash Lite entries (see E43, E44).
7. The prompt definitions let keyless hashes and stream ciphers score high and let key dependence miss lightweight block ciphers (see E17, E19).
8. Open-weight models ran on many rotating third-party providers, and many settings are not recorded (see E26, E27).

## 1. Inputs given to the models

**E1. zlib prompt is the SHA-256 prompt**
- What's wrong: in the genB inputs the request for `zlib` is the same as the one for `nettle-sha256`. The model is shown SHA-256 code under the name zlib.
- Example: Claude Sonnet 5 said "SHA256 is a keyless hash" for zlib in unstripped-asm. Kimi K3 said "full SHA-256 (Nettle) over a fixed public 56-byte message". GPT_5_Mini scored zlib high in every variant for the same reason.
- Affects: every model that has genB data (Claude, Gemini, GPT, Kimi, and others). The Gemini report says only its newest asm input (Flash3.5 asm run 6) gives zlib its own code. In genA and genC the zlib request differs from nettle-sha256, but I did not check that it holds real zlib code, so zlib may not be the same program across runs.
- Fix: rebuild the zlib input from the zlib binary, check it against nettle-sha256 with a hash comparison, and re-run zlib for all genB data.
- Severity: High
- Check: **verified** in `f73.db`. In nearly every model/variant group in genB, the zlib request hash equals the nettle-sha256 hash. In genA and genC no group matched. (The one genB zlib body I decoded contained SHA-256 code and no deflate/inflate code.)

**E2. RC2, RC5 and RC6 share one prompt**
- What's wrong: the three ciphers received the same request, an RC5 implementation. They are not three independent observations.
- Example: Claude Sonnet 5's RC2 answer says "f(x) implements RC5 key schedule". Opus 5 said "complete inlined RC5-32/12/8" for RC2.
- Affects: all genB runs, all variants (IR, asm, combined), all models. Any count of "block ciphers" counts RC5 three times.
- Fix: rebuild RC2 and RC6 inputs; check that the three request hashes differ; re-run those two programs.
- Severity: High
- Check: **verified** in `f73.db`. In nearly every genB model/variant group the RC2, RC5 and RC6 request hashes are identical. The RC2 body I decoded mentions RC5 many times and never RC2 or RC6. Not seen in genA or genC.

**E3. sha1 assembly prompt shows the hex helper**
- What's wrong: in the assembly variants the code shown for sha1 is `Sha1Digest_toStr`, a byte-to-hex helper, not the hash rounds. In genC the sha1 assembly prompt is only a tiny `main` stub.
- Example: Claude Sonnet 5 unstripped-asm scored sha1 confusion 0.05 with "a byte-to-hex-ASCII converter ... no key material". GPT_5_Mini scored sha1 0.05 in both asm variants. Kimi runs 2 to 5 saw a 418-token prompt where main was "a pure control-flow stub".
- Affects: all models, unstripped-asm and stripped-asm, and the assembly half of the combined variants (the model then splits its answer between IR and asm).
- Fix: make the extraction pick the function that holds the SHA-1 rounds; check the entry function of every prompt (see E7 for the general fix).
- Severity: High
- Check: **verified (partly)** in `f73.db`. Almost all genB sha1 asm request bodies contain `Sha1Digest_toStr` and no SHA-1 transform code in my keyword check; a handful of very large bodies do contain more. genC sha1 asm requests are tiny stubs. The keyword check is rough, so the exact split is not firm.

**E4. Harness-only prompts**
- What's wrong: for about 20 programs the entry function is a thin `benchmark_body` wrapper (a constant comparison) and the kernel is not in the prompt.
- Example: Gemma4_26B unstripped-ir run 1 scored nettle-aes, nettle-sha256, md5sum, picojpeg and qrduino 0.0 ("a standard equality check between two global memory buffers"). Kimi K2.7 genA gave eleven programs (aha-mont64, cubic, edn, md5sum, nettle-sha256, picojpeg, primecount, qrduino, st, statemate, tarfind) 0.0 on both layers from prompts of about 1.4k to 5k tokens.
- Affects: Gemma, Kimi, Nemotron (md5sum unstripped-ir run 1 scored 0.0, run 5 with a bigger prompt scored 1.0), DeepSeek. Mostly genA unstripped-ir.
- Fix: include the kernel and its callees in these prompts, or drop the 20 programs from any comparison until they are fixed.
- Severity: High

**E5. Callee bodies missing / "Called functions: None"**
- What's wrong: in assembly prompts the entry is a wrapper and the functions it calls are not included. The model scores the wrapper.
- Example: GPT prompts say "Called functions: None" in about half of the asm prompts (36 of 73 checked). DeepSeek Flash runs 2 to 5 on crc32 saw "main calls unknown benchmark()" and scored 0. Kimi camellia asm got diffusion 0.1 because the visible code was "single-byte XOR masking" with the real work in opaque calls.
- Affects: GPT, DeepSeek, Kimi, Claude (camellia 0.25, nettle-sha256 0.25, zlib 0.15 diffusion in asm), Gemini.
- Fix: always add the callee bodies (or the whole program) to asm prompts; log which prompts have no callees.
- Severity: High

**E6. Compiler stubs instead of the program**
- What's wrong: in stripped variants, and in some asm runs, the entry function is a compiler-generated stub (global destructor, PLT stub, static initialiser).
- Example: Gemini Flash3.5 stripped-ir run 1 scored chacha20 0.05/0.0 on `@function_1230` ("a simple control-flow helper"), and simon128_128 on `__do_global_dtors`. DeepSeek Flash stripped-ir scored RC5, RC2, noekeon, seed and gost2 near 0 ("a trivial initialization function"). Llama analysed PLT stubs and scored crc32, hc256 and threefish 0.0.
- Affects: Gemini Flash3.5, DeepSeek Flash, Llama, a few others. Mostly stripped variants, so "stripped vs unstripped" is partly a stub effect.
- Fix: choose the entry function by the main call graph, not by position; reject prompts whose entry function has only a few instructions.
- Severity: High

**E7. Wrong entry function (the general case)**
- What's wrong: E3 to E6 are all one root cause: the entry function the prompt names is not the one that holds the algorithm. In combined prompts the IR and the assembly can point at different functions.
- Example: Claude Sonnet 5 combined-unstripped sha1: confusion layer describes real SHA-1 (0.82), diffusion layer says "binary-to-hex encoding utility ... zero diffusion" (0.05). Gemini combined sha1: "IR defines the SHA-1 hash function ... the assembly shows the hex-formatting of the output".
- Affects: all models, asm and combined variants most.
- Fix: one entry function per program, stored in a table, used for IR, asm and combined; check by hand for a few programs per class.
- Severity: High

**E8. tea and redpike2: cipher folded into constants**
- What's wrong: the compiler folded the cipher into constants, and the prompts did not contain the cipher code.
- Example: Nemotron run 1 scored them 0.92 to 0.97 (the prompt held the cipher) and runs 2 to 5 scored 0.0 (cipher folded away).
- Affects: all models. The reports excluded them, but the pitch-deck and pooled plots may still contain them.
- Fix: build these two programs so the cipher is not constant-folded (or add a volatile input); re-run; until then exclude them everywhere, not only in the reports.
- Severity: Medium

**E9. serpent and camellia assembly prompts hold only a slice**
- What's wrong: the asm prompt for serpent holds only part of the cipher, and camellia is a wrapper.
- Example: Kimi serpent stripped-asm and unstripped-asm scored 0.4 and 0.5 with key dependence NONE ("one Serpent SubBytes layer ... no key input"); the prompt was about 9k tokens against 14k to 64k elsewhere. Camellia unstripped-asm ranges from 449 to about 263k input tokens across runs in genB data.
- Affects: all models, asm variants.
- Fix: same as E5 and E7; compare prompt size per program across variants and flag outliers.
- Severity: Medium

**E10. Prompts not stored for June data**
- What's wrong: request bodies are missing for the June file launches (gen0 and genA). Function-level or whole-program scope, prompt text, provider and token counts cannot be checked.
- Example: DeepSeek Flash run 1 (four variants), Gemini Flash2.5/Flash3/Pro2.5 pilots, GPT_OSS_20b June answers, Llama 3B June 23 pilots. The reports had to infer the input from the model's own words.
- Affects: those runs and any claim about them.
- Fix: label these runs "unverified input" in results tables, or re-run them and store bodies.
- Severity: Medium

**E11. Other input oddities mentioned in this session (from the session list only)**
- `@main.cold` as entry function and similar cold or split sections were listed as a problem. I did not find them in the reports, so I cannot give a case.
- Fix: grep all entry names for `.cold`, `.constprop`, `.isra` suffixes and check each by hand.
- Severity: Low

## 2. How runs were assembled

**E12. Run slots are stitched from several launches**
- What's wrong: "run k" is not one launch. The consolidation step fills each slot from whichever launches exist, sometimes from different days and providers.
- Example: Gemini Flash3.5 run 1 to 3 are stitched from several launches. DeepSeek Flash stripped-ir runs 2 to 5 come from two to three launches. Llama 3B run 1 comes from up to five launches per variant. GPT_OSS_20b slots mix pilots, genA, genB and a local Ollama launch.
- Affects: nearly all models.
- Fix: define a run as one launch with one prompt set; keep one table "run, launch, generation, prompt hash, provider" and publish it.
- Severity: High

**E13. Run 1 often has a different input from runs 2 to 5**
- What's wrong: run 1 sometimes saw a richer or different prompt than the repeats, so the first run is not a repeat of the others.
- Example: DeepSeek_V4_Flash run 1 had richer input; runs 2 to 5 lacked the callee body and gave crc32 a 0. Kimi K2.7 run 1 is genA/genB and runs 2 to 5 are genC with much smaller prompts (sha1 stripped-ir 0.88 in run 1 against 0.15 to 0.30 later). GPT_5_Mini/Nano run 1 used a raw prompt version unlike runs 2 to 5. Nemotron Super runs 1 to 4 genA wrapper prompts, run 5 genB.
- Affects: DeepSeek, Kimi, GPT, Nemotron, Qwen (unstripped-ir slot shift), Gemini.
- Fix: do not call these repeats; re-run with one prompt set; or report each launch separately.
- Severity: High

**E14. Backfill puts launch k-1 into slot k**
- What's wrong: when a slot has missing programs, the consolidation fills them from other launches (run_slots backfill). Slot membership then depends on the order of launches, not on a run design.
- Example: GPT_5_Mini/Nano have a few programs from later backfill launches (tagged genC by timestamp only). Gemma4_31B runs 2 and 3 have extra answers that are backfills, not runs. Haiku and Opus 5 have extra unslotted rows that were ignored. Qwen Plus (seven programs) and Max (eight) have a slot shift in unstripped-ir.
- Affects: GPT, Gemma, Claude, Qwen.
- Fix: state the backfill rule in the config; mark backfilled cells in results tables; prefer re-running missing cells in the same launch.
- Severity: Medium

**E15. Different max_tokens and providers inside one model's runs**
- What's wrong: settings that change answer length changed between runs. Most stored request bodies carry no max_tokens, so the limit cannot be checked.
- Example: Nemotron Super run 5 used max_tokens 40000, DeepInfra and a genB mix; runs 1 to 4 used genA and DigitalOcean. Nemotron combined runs 3 to 5 used DekaLLM. `models.json` lists 16000 for Nano and 40000 for Super, but run 1 bodies show none.
- Affects: Nemotron, possibly Kimi (truncated answers not checked).
- Fix: record max_tokens per launch; keep it the same across runs; log truncated answers.
- Severity: Medium

**E16. Unequal coverage inside a run**
- What's wrong: later runs and "runs above 5" have far fewer programs, and several runs miss a few programs.
- Example: Haiku runs 2 to 4 cover 10 programs and no combined variant. Llama runs 2 and up are partial. Gemma4_31B combined-unstripped has 70 answers and 4B has 71. Kimi has 72-of-73 runs. DeepSeek Flash has runs beyond five (some IR variants) with fewer programs each. Nemotron Super misses a few programs in combined runs.
- Affects: spread and flip counts, which depend on how many programs and runs each cell has.
- Fix: fill the gaps in the same launch design; show how many programs and runs each model contributes next to every number.
- Severity: Medium

## 3. Prompt design

**E17. Confusion is defined without a key**
- What's wrong: the prompt defines confusion as "structural non-linearity independent of a key". Unkeyed hashes and stream ciphers are therefore meant to score high.
- Example: chacha20 0.88, salsa20 0.87, hc256 0.9, nettle-sha256 0.88 for Claude Haiku; Gemini Flash3.5 gave all ten stream ciphers STRONG. RC4 scores high confusion and low diffusion.
- Affects: every model. The block-cipher versus "other" separation is blurred by design.
- Fix: decide what confusion should mean (cipher-like key mixing or any non-linearity), say so in the prompt, and report both readings.
- Severity: High

**E18. Diffusion and "input" are ambiguous**
- What's wrong: diffusion "does not require a key", and the word "input" is not defined. A model can read it as the program arguments.
- Example: Nemotron Super sometimes answers "input arguments (argc/argv) do not affect output" and scores diffusion 0.0, while other runs on the same prompt say STRONG.
- Affects: Nemotron most; any model that reads whole-program prompts.
- Fix: define input as the data block processed by the function, state that argc/argv do not count, and add one example.
- Severity: Medium

**E19. Key-dependence label is separate and misses real ciphers**
- What's wrong: key dependence is a separate label. When the key schedule is outside the analysed function, real ciphers get NONE. In the other direction, keyless programs get a key label.
- Example: simon128_128, speck96_96 and kn_cipher were labelled NONE by GPT, Gemini and others ("all inputs and constants are hardcoded ... no external secret"). Gemma4_26B labelled sha1, whirlpool, crc32, cubic, nbody, aha-mont64 as keyed ("the message is the secret", "globals act as a key"). Kimi labelled zlib NONE (by correct reading of the SHA-256 input, see E1).
- Affects: Gemma, GPT, Gemini, Kimi, DeepSeek. Key labels shift in asm (mostly INDIRECT) because of the missing callee bodies, not the model.
- Fix: put the key-schedule function into the prompt for keyed ciphers; define what counts as a key; add the key label to the result checks.
- Severity: High

**E20. Prompt text changed between versions**
- What's wrong: the prompt versions differ in wording and in what code text is included, and there is no documented version table. Labels in the reports come from hashes and text diffs of a few programs.
- Example: Gemini earliest version kept debug metadata and `.loc/.cfi` lines (camellia 132k characters); later versions cleaned them; the newest uses binary disassembly with address-named functions. Qwen run 1 "v1" kept raw indentation and DEBUG_VALUE lines. Llama 3B IR uses the longer "DEFINITIONS" template and asm uses a shorter one.
- Affects: all multi-launch models; "stripped vs unstripped" and "IR vs asm" comparisons.
- Fix: write a prompt version table with a hash per version; tag every launch with a version.
- Severity: Medium

**E21. Stripping is not clean**
- What's wrong: stripped IR in this input generation still carries the original function names (only debug info was removed), so "stripped" does not hide the program name in all versions.
- Example: Gemini checked chacha20, sha1 and camellia in Flash3.5 and Lite prompts of the same generation.
- Affects: stripped vs unstripped comparison for those generations; from reports only (I did not re-check).
- Fix: strip names in the input build and verify with a name grep.
- Severity: Medium

**E22. Output schema problems**
- What's wrong: some models copy schema placeholders into the answer, return blank fields, or omit the diffusion layer, so rows have no usable value.
- Example: Llama 3B and 70B wrote key_dependence "NONE | WEAK | INDIRECT | STRONG" (pc4, nsichneu) and justification "<Reasoning tied explicitly to f(x)>". GPT_OSS_120B and some GPT_OSS_20b rows have blank key dependence. Claude Opus 5 unstripped-ir has many confusion answers with no diffusion answer. Occasional parse_error rows.
- Affects: Llama, GPT, Claude Opus 5, Gemini (blank cells), Kimi (missing diffusion).
- Fix: validate answers against the schema; re-ask once on parse failure; count unparsed rows per model.
- Severity: Medium

## 4. Labels and program set

**E23. Debatable class labels**
- What's wrong: some programs sit in a class that is not obvious, and class means depend on that choice.
- Example: aha-mont64 is labelled numerical methods but models call it keyed (Gemini scored it 0.85). zlib (compression) is really SHA-256 in genB (E1). Stream ciphers are scored like block ciphers (E17).
- Affects: every plot grouped by class.
- Fix: write the label rule down; list borderline programs and show results with and without them.
- Severity: Medium

**E24. Broken or non-independent programs inside the 73**
- What's wrong: several programs are not valid items: zlib (E1), RC2 and RC6 (E2), tea and redpike2 (E8), and about 20 harness-only programs (E4).
- Affects: any count or mean over 73 programs; the reports exclude different subsets.
- Fix: keep one list of excluded programs in a config file and use it in all analysis.
- Severity: High

**E25. Class means use each report's own grouping**
- What's wrong: the family reports grouped programs by `known_cipher_type` in slightly different ways (Gemma uses block, stream, hash and classical, rest; GPT uses block, other crypto, non-crypto).
- Affects: cross-family reading of class pattern.
- Fix: one shared grouping table.
- Severity: Low

## 5. Model setup and providers

**E26. Open-weight models served by rotating providers**
- What's wrong: open-weight models were called through OpenRouter and the call went to many third-party providers. Quantisation and implementation can differ, and nobody checked. Proprietary models ran on one provider.
- Example: Gemma4_26B run 1 used Parasail, DeepInfra, Venice, NextBit, Cloudflare and others in one variant, and 24 answers have no provider stored. Kimi per-call provider varies widely. Nemotron was not checked for quantisation. Qwen 3.7 ran only on Alibaba.
- Affects: Gemma, Kimi, Nemotron, Llama, GPT_OSS, Qwen Coder and Next. Provider is missing for many Llama answers and for the Claude Opus 4.8 and Opus 5 rows.
- Fix: pin one provider per model (OpenRouter `provider` option, no fallback); record the provider on every row.
- Severity: High

**E27. Settings missing from configs/models.json**
- What's wrong: several models that have data are not in the configs, so API, temperature, reasoning and max_tokens are not recorded.
- Example: Kimi_K2.6 (reasoning 0, temperature missing, model_id kimi-k2), Claude Opus 4.8 and 4.8 Fast (token counts zero), Qwen3 Coder and Next, all Llama models, GPT_4.1_Nano. Gemini pilot models have no recorded settings.
- Affects: those models; run conditions cannot be compared.
- Fix: add every model that has data to `models.json` with the settings that were really used.
- Severity: Medium

**E28. Mislabelled or inconsistent model metadata**
- What's wrong: model names or metadata do not match what was called.
- Example: "Llama3.1_405B" is really `nousresearch/hermes-3-llama-3.1-405b`, a Hermes 3 fine-tune. Llama request bodies say `reasoning: enabled` but the metadata says off. Gemma3_4b metadata in the migrated AES database disagrees with the main config. GPT_4.1 is in the database but not in `results_long.csv`.
- Affects: Llama, Gemma, GPT.
- Fix: rename Llama3.1_405B; make metadata match the request bodies.
- Severity: Medium

**E29. Partial coverage**
- What's wrong: several models have little or no data, so model-to-model comparison covers different programs.
- Example: Opus 5 has 33 of 73 programs in unstripped-ir. Opus 4.8 and 4.8 Fast have unstripped-ir only (programs after minver missing). Opus 5 NoReasoning has 10 requests. Gemma4_26B_Local has no data. GPT_OSS_120B has 19 programs in one variant. Llama has no combined variant. Qwen Coder (45 programs) and Next (39) are single partial runs. Gemma4_31B has a single run. Kimi_K2.6 has no combined variants. Nemotron Nano 9B has 15 programs.
- Affects: any model ranking.
- Fix: finish these runs or drop the models from comparisons and say so.
- Severity: Medium

## 6. AES look-alike experiment

**E30. Old AES build: Rcon bug in AES_real**
- What's wrong: the old AES_real had an Rcon bug, so it is non-standard AES. Fixed to FIPS-197 on 2026-10-26.
- Example: Gemma, GPT, Kimi, Qwen, DeepSeek and old-build Gemini and Claude Sonnet 5 all scored this build.
- Affects: all old-setup AES results.
- Fix: re-run the old-setup models on the fixed build.
- Severity: High

**E31. Old AES_fourth had a broken control-flow graph**
- What's wrong: AES_fourth was meant to copy the AES control flow, but the old build had a broken CFG. The rebuild makes it match AES_real.
- Affects: all old-build AES_fourth scores, including DeepSeek Pro (no AES_fourth at all) and Gemma 4B (none).
- Fix: re-run on the fixed build.
- Severity: High

**E32. Old AES_real_old: main never calls AES**
- What's wrong: in the `*_old` AES_real the `main` only seeds the PRNG and never calls AES. The old real-AES baseline is therefore invalid.
- Example: Gemma said main only calls `rand()` or "does not pass the key". Claude Opus 4.8 on AES_real_old said main "seeds srand(time(0))" and AES_* functions are decoys.
- Affects: all `*_old` AES rows (Gemma, DeepSeek, GPT, Kimi, Qwen, Opus 4.x); real-versus-look-alike comparisons cannot be made. Note: reports ignored `*_old` files per the brief, but DeepSeek, GPT, Kimi, Qwen and Gemma have nothing else.
- Fix: re-run these models on the fixed whole-program build.
- Severity: High

**E33. Function-level (old) versus whole-program (new) prompts**
- What's wrong: old AES runs gave one function with its callees. New runs give the whole program with `main`. The two are not comparable.
- Example: Sonnet 5 (old) shows an IR versus assembly split on AES_first and AES_second that is probably tied to different prompt content.
- Affects: all AES comparisons across old and new models.
- Fix: use one prompt type for all AES models.
- Severity: High

**E34. Different calling setup: Claude CLI versus Gemini API**
- What's wrong: Claude 5.5 ran through the Claude CLI, which adds its own system text. Gemini ran through the AI Studio API with no system prompt, default temperature (not 0.2) and different thinking settings. They are not like-for-like with the OpenRouter runs.
- Affects: Claude 5.5 versus Gemini 3.5 Flash Lite, 3.6 Flash, 3.8 Flash.
- Fix: run both through the same path, with the same system prompt and temperature, or state the difference beside every AES figure.
- Severity: Medium

**E35. Single runs and small coverage**
- What's wrong: most AES models have one run, so no spread can be reported. Gemini 3.5 Flash Lite has five.
- Example: Gemini 3.6 and 3.8 Flash have one run each, IR only, with no asm or combined. CLI runs have no combined variant. DeepSeek Pro has run 1 only. GPT repeat runs exist for GPT_OSS_20b AES_third and AES_fourth only. Haiku 4.5, Opus 5 and Opus 5 NoReasoning have no AES run at all. Kimi_K3 has none.
- Fix: five runs for every model and variant, same launch.
- Severity: Medium

**E36. Old AES database oddities**
- What's wrong: the old AES database holds `*_old` program names (Opus 4.7 has just AES_real_old per variant), no request bodies, tokens or providers for DeepSeek and GPT rows, and blank key dependence for GPT_OSS_120B and some GPT_OSS_20b rows.
- Affects: old-setup AES rows.
- Fix: migrate with bodies, or re-run (see E30 to E32).
- Severity: Low

**E37. Key dependence on look-alikes is read as keyed by construction**
- What's wrong: look-alikes add the key into the state, so models give them STRONG key dependence even when confusion is low. This is not a data error but the experiment cannot separate "keyed" from "cipher-like" with this label.
- Affects: all AES results. From reports only (Claude AES report).
- Fix: report key dependence separately from confusion in the AES figure.
- Severity: Low

## 7. Analysis and plotting

**E38. Pooling input generations**
- What's wrong: pooled plots and group-level means put genA, genB and genC runs together, and E1 to E8 differ across generations.
- Example: the Qwen and Kimi reports note group statements "based on pooled runs".
- Affects: any pooled figure or table.
- Fix: plot by generation first, then pool only generations with the same input.
- Severity: High

**E39. Class means cross unequal coverage**
- What's wrong: class means depend on which programs each model has (E16, E29). Gemma, GPT and others used their own grouping (E25).
- Affects: class-level comparison across models.
- Fix: compare on the common program set only.
- Severity: Medium

**E40. Spread depends on a threshold**
- What's wrong: flip counts use a 0.7 confusion threshold and confusion only; diffusion was not compared. Counts of programs that change label are approximate.
- Affects: DeepSeek, Gemma, Qwen consistency reports.
- Fix: put the threshold in a config and show a few thresholds.
- Severity: Low

**E41. Genuine variability is mixed with input effects**
- What's wrong: large run-to-run flips often come from input changes (E13), but some come from identical prompts (Kimi salsa20 unstripped-asm diffusion 0.85, 0.8, 0.15, 0.1; Nemotron sha1 stripped-asm confusion 0.96, 0.6, 0.75, 0.2, 0.95). Without per-launch prompt hashes the two cannot be separated.
- Affects: all run-consistency statements.
- Fix: compute spread only over runs with identical prompt hash.
- Severity: High

**E42. Swing and spread compared across unequal inputs**
- What's wrong: models with a richer run 1 (DeepSeek Flash) or a different run 5 (Nemotron Super, max_tokens 40000, different mix) look more or less stable than models whose five runs are one input.
- Example: DeepSeek Flash run 1 versus runs 2 to 5 (crc32 callee missing). Nemotron Super md5sum unstripped-ir 0.0 in four runs, 1.0 in run 5.
- Affects: all cross-model swing comparisons.
- Fix: after the clean re-run, compare models only on runs with the same input and settings.
- Severity: High

**E43. AES plot merges old and new setups**
- What's wrong: the pitch-deck AES plot puts old-setup models (old build, function-level) and new-setup models (fixed build, whole-program) in one figure.
- Affects: the pitch-deck AES figure.
- Fix: split into two panels, or re-run everything on the fixed setup (E30 to E33).
- Severity: High

**E44. Two Gemini Flash Lite labels in the AES plot**
- What's wrong: the plot shows two similarly named entries, old `Gemini_Flash3.5_Lite` (OpenRouter, one run, old build) and new `Gemini_3.5_Flash_Lite` (AI Studio, five runs, fixed build).
- Fix: rename the labels so the setup shows (for example add "old build" or "AI Studio").
- Severity: Medium

## 8. Tooling / runner issues

**E45. Hung non-streaming requests auto-retried**
- What's wrong: in the Gemini AI Studio runner a non-streaming request hung past the timeout and was auto-retried, so calls were wasted. From the session notes only, not in the family reports.
- Affects: Gemini AES runs (quota and cost).
- Fix: stream the response, set a hard timeout, cap retries.
- Severity: Low

**E46. Empty answer saved as done**
- What's wrong: a mid-stream 503 error was once saved as an empty answer marked done. It was fixed and redone. From the session notes only.
- Affects: any Gemini AES row from before the fix; check that none remain.
- Fix: do not mark done unless the answer parses; count empty answers.
- Severity: Medium

**E47. Retries count against free-tier quota**
- What's wrong: every 503 or 429 retry counts against the free-tier quota, which slows the run and pushes it across days.
- Affects: Gemini AI Studio runs.
- Fix: back off longer; use a paid key for the final run.
- Severity: Low

**E48. 3.8 Flash stitched from about eight launches across three keys**
- What's wrong: the AES 3.8 Flash run is stitched from about eight launches across three keys on different days (same prompts). Same pattern as E12; a stripped-ir AES_first confusion result for 3.6 Flash was re-run once.
- Affects: Gemini 3.8 Flash and 3.6 Flash AES results.
- Fix: run each model's AES set in one launch with one key.
- Severity: Medium

**E49. Per-run JSON files and CSV disagree with the database**
- What's wrong: per-run JSON files for Llama mostly hold "pending" entries (scores came from the database). Flash has runs above 5 in `results_long.csv` that other tools ignore. GPT_4.1 is in the database but not in the CSV. Some token counts are zero or missing (Opus 4.8, Gemma4_26B unstripped-ir run 1).
- Affects: any analysis that reads only one of the three sources.
- Fix: choose the database as the single source and regenerate the CSV and JSONs from it.
- Severity: Medium

## Checklist for a clean re-run

1. Fix the inputs: zlib, RC2, RC6, sha1 asm, tea, redpike2, harness-only programs, compiler stubs, missing callees (E1 to E9). Compare request hashes per program to confirm no duplicates.
2. Write the entry-function table and the prompt version table, with a hash per version (E7, E20).
3. Decide the prompt definitions (confusion, diffusion, "input", key dependence) and fix the output schema (E17 to E19, E22).
4. Freeze the program list, class labels and exclusions in one config file (E23, E24, E25).
5. Add every model to `models.json` with real settings; pin one provider per open-weight model; rename Llama3.1_405B (E15, E26, E27, E28).
6. Run each model as five whole launches: one prompt set, one provider, one max_tokens, no backfill (E12 to E16).
7. Rebuild AES on the fixed build; run all AES models with whole-program prompts through the same path, five runs each (E30 to E35).
8. Make the Gemini runner safe: streaming, timeouts, no empty "done" rows, one key per launch (E45 to E48).
9. Analyse by input generation, on the common program set, with spread only over identical prompts (E38 to E42).
10. Split or relabel the AES plot (E43, E44).
