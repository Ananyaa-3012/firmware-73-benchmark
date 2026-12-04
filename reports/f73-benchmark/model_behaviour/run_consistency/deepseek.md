# DeepSeek models: run-to-run consistency

Scope: runs 1 to 5 of each variant (the canonical slots in f73.db, which also drive results_long.csv), for DeepSeek_V4_Flash and DeepSeek_V4_Pro, both via OpenRouter (reasoning on, temperature 0.2). tea and redpike2 are excluded (broken prompts). "Flip" below means one program whose confusion score differs by 0.7 or more between two runs of the same variant. A run slot is not always one launch: the f73.db run slots were stitched from several launches, and the launch, input generation and provider are listed for each.

## DeepSeek_V4_Flash

**Runs and sources (runs 1 to 5, per variant):**

| variant | run 1 | runs 2-5 | providers |
|---|---|---|---|
| unstripped-ir | genA file launch (2026-06-19 / 06-22), imported, no prompt body or provider kept | genA db launches D:19, run:1, run:17, run:33 (2026-06-25/26), function-level: main plus called functions, benchmark body missing | runs 2-5: 7 to 8 different providers per run (Cloudflare, GMICloud, StreamLake, Novita, ...) |
| stripped-ir | genA file launch 2026-06-22, imported | genA, launches D:1, D:20, run:2, run:46, run:34 (each run slot assembled from two launches); prompts of two different sizes in the same run | many (Novita, Alibaba, AtlasCloud, Cloudflare, GMICloud, Baidu, ...) |
| unstripped-asm | genA file launch 2026-06-22, imported | genA, D:21, run:3, run:19, run:47 | 4 to 12 providers per run |
| stripped-asm | genA file launch 2026-06-22, imported | genA, D:22, run:4, run:36, run:20 | 3 to 11 providers per run |
| combined-unstripped | genB, db run 567 + 578 (2026-08-14/20), whole program, very large prompts | genB runs 2-4 (db runs 577 to 580, 2026-08-20); run 5 is genC (db run 565, 2026-09-23) for 63 programs, a much shorter prompt | mostly Parasail, with DeepInfra, StreamLake and a few others |
| combined-stripped | genB, db run 573 | genB, db runs 576, 575, 574 and 566 (identical prompt text for the crc32 check) | mostly Parasail, run 5 mostly Baidu and AtlasCloud |

Provider note: OpenRouter rotated providers inside one run (a single run slot used between 3 and 12 providers), so provider is not constant within any run and cannot be cleanly tied to a run-level change.

### What changed between runs

- **unstripped-ir: run 1 versus runs 2 to 5 is an input difference, not model noise.** The run 2-5 prompts for crc32 contain main plus seven stub-like helper functions; `benchmark()` is a wrapper that calls `benchmark_body.constprop.0`, which is not in the prompt. In runs 2 to 5 about a dozen programs have a justification saying the core body is not provided (13, 15, 10 and 14 programs in runs 2 to 5, against one in run 1), and about twenty programs per run get confusion near 0. In run 1 only a handful of programs are near 0 and the same programs are scored as the actual algorithm. Run 1's prompt could not be read (imported file), so "richer input" is inferred from the answers.
  - crc32: run 1 0.85 ("deterministic LCG seeded with 0 ... iterative table-driven mixing"); runs 2 to 5 all 0.0 ("benchmark body is not provided, but the harness is linear", "core benchmark function is not defined in the IR").
  - nettle-aes: run 1 0.98, key INDIRECT ("implements AES-256 with fixed key"); runs 2 to 5 0.0, diffusion 0.0 ("benchmark functions are stubs or not provided").
  - md5sum: run 1 0.98; run 3 0.0 ("trivial stubs and a comparison to a constant"). nettle-sha256, picojpeg, huffbench, qrduino, edn, nbody show the same pattern.
  - Programs whose helpers happened to be present (sha1, most block ciphers) stay stable across all five runs (sha1 0.9 to 0.95 each run).
- **stripped-ir: run 1 is the odd run, in the opposite direction.** Run 1 has the most near-zero answers (24 near-zero confusion against 6 to 11 in runs 2 to 5), mostly because the model analysed a compiler-generated stub ("trivial initialization routine ... reads a flag, optionally calls __cxa_finalize"). RC2, RC5, gost2, kn_cipher, noekeon, seed, simon128_128 and rabbit are 0.0 in run 1 and 0.85 to 0.95 in later runs (noekeon 0.0 then 0.95, 0.98, 0.95, 0.95). Later runs still have a few of these stub answers (autokey, bzip2, firmware_bitxor_verse1 stay at 0.0 in all runs). Within runs 2 to 5 the prompt sizes are mixed (about 31 vs 12 function bodies for crc32 depending on the launch), so part of the later spread is also input.
- **unstripped-asm and stripped-asm:** the runs agree closely at the class level; only a few programs flip (4 in unstripped-asm, 9 in stripped-asm across all five runs). No stub-collapse wave. Example: stripped-asm bzip2 0.0 with Cloudflare in run 2 and 0.9 with Venice in run 4, which is a different launch and provider.
- **combined-stripped:** all five runs have the same prompt (crc32 prompt identical across runs; token medians match) and no program flips by 0.7 or more. The most stable variant. Run 5 is a different launch and different providers but gives the same class pattern.
- **combined-unstripped:** runs 1 to 4 share the same whole-program prompt; run 5 is genC with a much shorter prompt (about 20k tokens against about 110k). Class-level results are unchanged. Five programs flip. Example, camellia, all four genB runs on the same prompt and the same provider (Parasail): 0.95, 0.15, 0.95, 0.05. That is genuine model variability, not provider or input.
- **Genuine model variability (same prompt):** besides camellia above, slre (unstripped-ir, same provider Novita, same prompt): 0.9 in run 2, 0.0 in run 5; picojpeg (stripped-ir, Novita): 0.1 in run 2, 0.85 in run 5.

Overall for Flash: input version explains the large, systematic differences (unstripped-ir run 1 versus later; stripped-ir run 1); the remaining flips are scattered single programs where even identical prompt and provider can give 0.95 then 0.05.

## DeepSeek_V4_Pro

**Runs and sources:**

| variant | run 1 | run 2 | run 3 | run 4 | run 5 |
|---|---|---|---|---|---|
| unstripped-ir | genB db 613 (2026-08-25) + 6 programs from a June genA file | genB (982) | genB (988) | genC (1422) | genC (1416) |
| stripped-ir | genB (614) | genB (983) | genB (989) | genC (1423) | genC (1417) |
| unstripped-asm | genB (615) | genB (984) | genB (990) | genC (1418) | genC (1424) |
| stripped-asm | genB (616) | genB (985) | genB (991) | genC (1419) | genC (1425) |
| combined-unstripped | genB (617) | genB (986) | genB (992) | genC (1420) | genC (1426) |
| combined-stripped | genB (618) | genB (987) | genC (1421) | genC (1421/993) | genC (1427) |

(Some slots have a few programs from a neighbouring launch; the genB-to-genC switch happened around 2026-09-22/23.)

Prompt size changes from run to run, read from the stored crc32 request bodies:

- **assembly variants:** run 1 is the whole assembly file with debug directives (about 76k characters unstripped, about 18k stripped, for crc32). Runs 2 and 3 are function-level cleaned assembly (about 2k characters). Runs 4 and 5 are a genC disassembly with main and its called functions (about 2k characters, different text).
- **combined variants:** run 1 is the large whole-program prompt (about 79k characters unstripped, about 19k stripped); runs 2 and later are far shorter (6k to 8k characters). The combined-unstripped run 1 therefore saw roughly six times more text than later runs.
- **IR variants:** small differences (about 5k to 6k characters), with runs 4 and 5 including more called functions.
- **Providers:** StreamLake handled most IR and combined calls; the assembly variants rotated across 13 to 17 different providers per run (Baidu, Alibaba, GMICloud, DigitalOcean, BaseTen, DeepInfra, ...).

### What changed between runs

- Run-level averages are stable for every variant; no run is an outlier the way Flash's run 1 is. The prompt shrinks from run 1 to later runs (assembly and combined variants), yet class-level behaviour does not visibly change: block ciphers, hashes and stream ciphers stay high, checksums low.
- Flips are more frequent for Pro than Flash: stripped-asm has 22 programs that flip by 0.7 or more across runs, combined-stripped 12, unstripped-asm 13, the other variants 5 to 9. Most of the combined-stripped and stripped-asm flips are between runs 3, 4 and 5, i.e. after the move to genC prompts.
- **Same prompt, same provider, different answer (StreamLake):**
  - combined-stripped aes_one_round, runs 3, 4, 5: 0.1, 0.0, 0.85, all StreamLake. a51: 0.55 (Cloudflare), 0.1, 0.85 (StreamLake).
  - combined-unstripped sha1 (runs 4 and 5, StreamLake, genC): 0.0 then 0.95. hill_cipher: 0.15 then 0.85.
  - stripped-ir aes_one_round (runs 4 and 5): 0.95 then 0.0; unstripped-ir RC4 0.8 then 0.0.
  These cases show variability that is not explained by a provider or prompt change.
- **Provider-confounded cases:** in the assembly variants the provider changes between runs for the same program (unstripped-asm cast128: BaseTen 0.0, GMICloud 0.95; md5sum: DigitalOcean 0.0, DeepInfra 0.7; stripped-asm huffbench: SiliconFlow 0.0, DigitalOcean 0.9). From the data alone these cannot be separated from random variability because the same flip also occurs with a fixed provider.
- Bad-prompt cases: Pro unstripped-asm run 1 (a whole assembly file) gave crc32 0.0 with diffusion 1.0, and run 1 RC4 0.0 and 0.0; later runs of RC4 in the same variant ranged from 0.0 to 0.9 depending on provider and run.

## Family summary

- Flash shows a clear input-version effect: for unstripped-ir, runs 2 to 5 saw prompts lacking the benchmark body (crc32 "main calls unknown benchmark()" style), so large algorithm programs (nettle-aes, md5sum, crc32, picojpeg and others) scored 0.0 in those runs while run 1 scored them as the real algorithm. The brief's earlier lead is confirmed for unstripped-ir.
- For Flash stripped-ir, run 1 is the stub-function run (opposite direction); for assembly and combined variants Flash is consistent across runs.
- Pro changed input generation and prompt size between runs (whole-file run 1, function-level runs 2 and 3, genC runs 4 and 5) without a visible change in class-level behaviour, but with more per-program flips than Flash.
- Same-prompt, same-provider flips (Flash camellia, Pro aes_one_round, sha1) show genuine model variability at temperature 0.2 with reasoning on.
- Provider rotation was heavy and not recorded for Flash run 1; provider cannot be isolated as a cause of any systematic shift.

## Data caveats

- Flash run 1 for the four non-combined variants has no stored prompt or provider; its input is inferred from outputs.
- Many run slots are stitched from two to three launches (Flash stripped-ir runs 2 to 5, Pro unstripped-ir and some combined runs), so "run k" is not one launch.
- I read stored prompts for crc32 (and a few other programs) only, not all 73; prompt-size claims are for crc32 plus token medians.
- Flash has extra runs beyond five in results_long.csv (up to 17 for some IR variants, with fewer programs each); not analysed here. Pro has a few partial sixth runs.
- Counts of flips use a 0.7 confusion threshold and confusion only; diffusion not compared.
- tea and redpike2 excluded.
