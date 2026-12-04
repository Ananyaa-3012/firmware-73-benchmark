reviewed_commit: 87c1b500e8b96299cef5c6d85f0b2fbc11dce58f
VERDICT: PASS

Round 2. Scope: `code/sm4-md5-lookalikes/` at 87c1b50, compared with round 1 (5a16c7b).
Precondition, not a code issue: the code plan was edited in this commit. Its sha256 is now 96b19d81…, but the approved hash in state.json is 3671b319…, so the `code-plan:sm4-md5-lookalikes` gate must be re-approved before the impl-review gate. The spec is unchanged and its hash still matches.
`check-approval` still prints "gate ... is not in config gates.registry" (a tool or config problem). Approval status was checked by hand against `context/state.json` instead.

## Plan coverage (updated plan)

| Plan item | Implemented | Where | As planned |
|---|---|---|---|
| SM4_real: libsms4 unchanged plus a copy of the test driver with neutral text | yes | SM4_real/Makefile, SM4_real/src/sms4_test.c:47-76 | yes (`git diff 5a16c7b..HEAD -- libsms4` is empty) |
| Look-alikes, functions.py, extract_asm.py, build_prompts.py | unchanged since round 1 | | yes |
| lift_ir.py RetDec timeout from config | yes | lift_ir.py:22 (`CFG["retdec_timeout_s"]`) | yes |
| tests/test_pipeline.py, 21 tests | yes | tests/test_pipeline.py | yes |
| run_llm.py: RunContext, truncation, tag, key rotation, Langfuse names from config | yes | run_llm.py:23-27, 48-51, 214-216, 300, 157-160, 197-198, 318-319 | yes |
| run_context.py | yes | pipeline/run_context.py | yes |
| run_tmux.sh: `runs` and `pilot` modes, interpreter and stagger from config | yes | run_tmux.sh:4-19 | yes |
| build_extract.sh: usage line, interpreter and variants from config | yes | build_extract.sh:4, 10-11 | yes |
| Deviation (SM4_real driver copy) recorded | yes | execution.md:23, plan:16 | |

## Blocking

None in the code.

## Should fix (not blocking)

- sm4_md5.yaml:58-79: 14 of 16 models still have `rpm: null`, so they fall back to `default_rpm: 10`. The researcher should confirm the rates before the counted runs.
- sm4_md5.yaml:5: `experiment_id` is not read by any code. It is harmless as a label.
- run_llm.py:224: the docstring says `run_one` returns a str, but it returns `(status, failure)`. This is cosmetic.
- sm4_md5.yaml:12: the comment says `programs` is read by "data_dir … prompts/", which is fine. There are no other stale keys.

## Round-1 items: status

- No tests → fixed. `pytest code/sm4-md5-lookalikes/tests -q` gives "21 passed in 0.51s". The tests cover our_functions, clean_ir, committed IR and prompts, resume, truncation, sha256 refusal, key rotation and the retry limit. No API calls are made.
- SM4_real names the algorithm in stripped inputs → fixed.
  - `grep -ilE "sms4|sm4|lucifer|sbox"` over data/ir/stripped, data/asm/stripped and the stripped prompts matches no files. The only matches are in the `*_unstripped_*` prompts, which is expected because they contain the symbol names.
  - The libsms4 diff is empty.
- Truncated answers saved as ok → fixed. run_llm.py:214-216 saves them as `truncated`, and resume (run_llm.py:209) skips only `ok`. Two tests cover this.
- Tag from raw argv → fixed. The tag comes from `a.models` (run_llm.py:300). `--dry-run --models=Kimi_K3` gives "1 models … 40 calls".
- Only one AI Studio key used → fixed. On 429 the code rotates through the 3 `key_vars` (run_llm.py:157-160, rotate_key at 79-82), and only the variable name is logged. Keys travel only in headers. 502 is still limited by max_attempts. That is acceptable: it is not in the spec's until-ok list.
- Hard-coded values and unused config keys → fixed.
  - Moved to config: retdec_timeout_s, python_ghidra/python_llm and tmux_stagger_s.
  - `reasoning`, `compiler` and `cflags` were removed. `variants` is read by build_extract.sh:11, and the langfuse formats are read by run_llm.py:186, 189.
- RunContext → fixed. When RP_RUN_DIR is set, the config comes from `ctx.config()` (the run's snapshot), outputs go to `ctx.path("artifacts"/"logs"/"metrics")`, and `save_final_metrics` is called (run_llm.py:318-319). When RP_RUN_DIR is set but the directory has no run.json, the script stops with FileNotFoundError. That is the correct behaviour.
- run_tmux.sh pilot vs counted runs → fixed, with separate `runs <run.sh…>` and `pilot [labels]` modes.
- build_extract.sh usage line → fixed.

## Verified (command → result)

- `runs code-version` printed reviewed_commit_line 87c1b500e8b96299cef5c6d85f0b2fbc11dce58f and `uncommitted_reviewed_files: []`. `git status --porcelain code` shows nothing.
- `py_compile pipeline/*.py` (firmware env): no errors.
- `run_llm.py --dry-run`: "16 models, runs [1, 5] x 40 prompts = 2400 calls".
- Prompt sha256 recomputed against prompts/manifest.csv: 40/40 match.
- `grep -c '^define'` in the stripped and unstripped IR gives 5/5/8/5/5 for real/first/second/third/fourth, equal across the two kinds. `grep -c insn.addr data/ir/*/*.ll` gives 0 in every file.
- Symbolic verification: not applicable (no numeric formulas).
- Not run: any LLM call, run_tmux.sh, run.sh, or a rebuild.
