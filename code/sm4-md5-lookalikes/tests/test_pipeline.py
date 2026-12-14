"""Tests for the parts of the sm4-md5-lookalikes pipeline that results depend on. No API calls are made.
Run:  ~/miniconda3/envs/firmware/bin/python -m pytest code/sm4-md5-lookalikes/tests -q"""
import hashlib
import importlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "pipeline"))

from functions import STARTUP, our_functions  # noqa: E402

PROGRAMS = ["SM4_real_O3", "SM4_first_O3", "SM4_second_O3", "SM4_third_O3", "SM4_fourth_O3"]
OURS = {"main", "sms4_init_sbox32", "sms4_set_encrypt_key", "sms4_set_decrypt_key", "sms4_encrypt"}
DEAD = {"sms4_expand_key", "sms4_expand_key_rev", "sms4_encrypt_block"}


def lift_module():
    """Import lift_ir.py (module level only reads the config)."""
    return importlib.import_module("lift_ir")


# ---------------------------------------------------------------- our_functions (functions.py)

@pytest.mark.parametrize("prog", PROGRAMS)
def test_our_functions_keeps_all_source_functions_and_no_startup(prog):
    """Every function from our C files is kept (incl. never-called ones); start-up code is dropped."""
    names = set(our_functions(ROOT / "data/bin/unstripped" / prog).values())
    expected = OURS | (DEAD if prog == "SM4_second_O3" else set())
    assert names == expected
    assert not names & STARTUP


def test_our_functions_addresses_match_nm():
    """Returned addresses are exactly the nm addresses of those symbols."""
    binary = ROOT / "data/bin/unstripped/SM4_second_O3"
    keep = our_functions(binary)
    nm = subprocess.run(["nm", "--defined-only", str(binary)], capture_output=True, text=True, check=True).stdout
    for addr, name in keep.items():
        assert re.search(rf"^0*{addr:x} [Tt] {re.escape(name)}$", nm, re.M), name


# ---------------------------------------------------------------- clean_ir (lift_ir.py)

SAMPLE_IR = """source_filename = "test"
@SMS4_sbox_at_7020 = constant [2 x i8] c"\\D6\\90"
@Lucifer__outerbridge__DFLTKY_at_3090 = constant [2 x i8] c"\\01\\23"
@global_var_6120 = global i64 0
declare i32 @memcmp(i8*, i8*, i64)

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  ret i64 0, !insn.addr !0
}

define i64 @function_2de0(i64 %arg1) local_unnamed_addr {
dec_label_pc_2de0:
  %1 = add i64 %arg1, ptrtoint ([2 x i8]* @SMS4_sbox_at_7020 to i64), !insn.addr !1
  ret i64 %1, !insn.addr !2
}

define i64 @sms4_encrypt(i64 %arg1) local_unnamed_addr {
dec_label_pc_2de0:
  ret i64 %arg1, !insn.addr !3
}
!0 = !{i64 4096}
!1 = !{i64 11744}
"""
KEEP = {0x2DE0: "sms4_encrypt"}


def test_clean_ir_drops_startup_and_metadata():
    out = lift_module().clean_ir(SAMPLE_IR, KEEP)
    assert "@_init" not in out                                      # start-up function removed
    assert "insn.addr" not in out and not re.search(r"^!\d+ = ", out, re.M)   # metadata removed
    assert "define i64 @function_2de0" in out                       # ours, stripped name
    assert "define i64 @sms4_encrypt" in out                        # ours, unstripped name
    assert "@global_var_6120" in out and "declare i32 @memcmp" in out  # globals / declarations kept


def test_clean_ir_neutral_names_only_when_asked():
    lift = lift_module()
    kept = lift.clean_ir(SAMPLE_IR, KEEP, neutral_names=False)
    assert "@SMS4_sbox_at_7020" in kept and "@Lucifer__outerbridge__DFLTKY_at_3090" in kept
    neutral = lift.clean_ir(SAMPLE_IR, KEEP, neutral_names=True)
    assert "SMS4" not in neutral and "Lucifer" not in neutral
    assert "@global_var_7020" in neutral and "@global_var_3090" in neutral
    assert "@global_var_6120" in neutral                            # existing neutral names untouched


@pytest.mark.parametrize("prog", PROGRAMS)
def test_committed_ir_is_clean(prog):
    """The committed IR inputs: only our functions, no metadata, no algorithm names in the stripped view."""
    n_ours = len(our_functions(ROOT / "data/bin/unstripped" / prog))
    for kind in ("unstripped", "stripped"):
        text = (ROOT / "data/ir" / kind / f"{prog}.ll").read_text()
        assert text.count("\ndefine ") == n_ours
        assert "insn.addr" not in text
    stripped = (ROOT / "data/ir/stripped" / f"{prog}.ll").read_text()
    assert not re.search(r"sms4|sm4|lucifer|sbox", stripped, re.I)


def test_stripped_prompts_name_no_algorithm():
    for f in (ROOT / "prompts").glob("*__*_stripped__*.txt"):
        text = f.read_text()
        program_part = text  # the whole prompt; templates contain no algorithm names either
        assert not re.search(r"sms4|lucifer|sbox", program_part, re.I), f.name


# ---------------------------------------------------------------- run_llm.py (resume, sha256 check, retries)

@pytest.fixture
def rl(monkeypatch, tmp_path):
    """run_llm imported as a pilot (no RP_RUN_DIR), with its call folder in a temp dir and no Langfuse/API use."""
    monkeypatch.delenv("RP_RUN_DIR", raising=False)
    sys.modules.pop("run_llm", None)
    mod = importlib.import_module("run_llm")
    monkeypatch.setattr(mod, "CALLS", tmp_path / "calls")
    monkeypatch.setattr(mod.time, "sleep", lambda s: None)
    return mod


def _row(mod, name="SM4_first_O3__asm_stripped__confusion.txt"):
    rows = list(__import__("csv").DictReader(open(mod.PROMPTS / "manifest.csv")))
    return next(r for r in rows if r["file"] == name)


MODEL = {"label": "Test_Model", "provider": "openrouter", "model_id": "x/y", "rpm": 6000}


def _write_call(mod, row, status):
    out = mod.CALLS / MODEL["label"] / "run1" / row["file"].replace(".txt", ".json")
    out.parent.mkdir(parents=True)
    out.write_text(json.dumps({"status": status}))


def test_resume_skips_ok_calls(rl, monkeypatch):
    row = _row(rl)
    _write_call(rl, row, "ok")
    monkeypatch.setattr(rl, "traced_call", lambda *a: pytest.fail("an ok call was sent again"))
    assert rl.run_one(MODEL, 1, row) == ("skipped", None)


@pytest.mark.parametrize("previous", ["failed", "truncated"])
def test_resume_resends_failed_and_truncated(rl, monkeypatch, previous):
    row = _row(rl)
    _write_call(rl, row, previous)
    sent = []
    monkeypatch.setattr(rl, "traced_call",
                        lambda *a: (sent.append(1) or {"http": 200, "text": "{}", "finish": "stop", "attempts": 1}, "t"))
    status, fail = rl.run_one(MODEL, 1, row)
    assert sent and status == "ok" and fail is None


def test_truncated_answer_is_not_ok(rl, monkeypatch):
    row = _row(rl)
    monkeypatch.setattr(rl, "traced_call",
                        lambda *a: ({"http": 200, "text": "{", "finish": "length", "attempts": 1}, "t"))
    status, fail = rl.run_one(MODEL, 1, row)
    assert status == "truncated" and fail["status"] == "truncated"
    saved = json.loads((rl.CALLS / MODEL["label"] / "run1" / row["file"].replace(".txt", ".json")).read_text())
    assert saved["status"] == "truncated"


def test_changed_prompt_is_refused(rl, monkeypatch):
    row = dict(_row(rl))
    row["sha256"] = hashlib.sha256(b"something else").hexdigest()
    monkeypatch.setattr(rl, "traced_call", lambda *a: pytest.fail("a changed prompt was sent"))
    with pytest.raises(SystemExit):
        rl.run_one(MODEL, 1, row)


def test_aistudio_key_rotation_on_429(rl, monkeypatch):
    """A 429 switches to the next AI Studio key at once (no wait); the call then succeeds."""
    used = []

    def fake_call(model_id, prompt, routing=None, system=None):
        used.append(rl.api_key("aistudio")[0])
        return {"http": 429, "error": "quota"} if len(used) == 1 else {"http": 200, "text": "ok"}

    monkeypatch.setitem(rl.CALL, "aistudio", fake_call)
    monkeypatch.setattr(rl, "_key_idx", {"openrouter": 0, "aistudio": 0})
    for k in rl.CFG["providers"]["aistudio"]["key_vars"]:
        monkeypatch.setenv(k, "dummy")
    res = rl.call_with_retry({"label": "G", "provider": "aistudio", "model_id": "g", "rpm": 6000}, "p")
    assert res["http"] == 200 and res["attempts"] == 2
    assert used == ["GEMINI_API_KEY_1", "GEMINI_API_KEY_2"]


def test_openrouter_gives_up_after_max_attempts(rl, monkeypatch):
    calls = []
    monkeypatch.setitem(rl.CALL, "openrouter", lambda m, p, r=None, s=None: calls.append(1) or {"http": 503, "error": "busy"})
    res = rl.call_with_retry(MODEL, "p")
    assert res["http"] == 503 and len(calls) == rl.CFG["retry"]["max_attempts"]


def test_progress_file_written_and_finalised(rl, monkeypatch, tmp_path):
    """write_progress: counts, percent and state are right, and the file is replaced atomically (no .tmp left)."""
    monkeypatch.setattr(rl, "METRICS", tmp_path / "metrics")
    counts = {"M": {"ok": 3, "failed": 1}}
    fails = [{"timeout": True}]
    rl.write_progress("M", 8, counts, fails, "2026-12-04T00:00:00+00:00")
    p = json.loads((tmp_path / "metrics" / "progress_M.json").read_text())
    assert (p["state"], p["done_calls"], p["percent"], p["ok"], p["failed"], p["timeouts"]) == ("running", 4, 50.0, 3, 1, 1)
    rl.write_progress("M", 8, counts, fails, "2026-12-04T00:00:00+00:00", final=True)
    assert json.loads((tmp_path / "metrics" / "progress_M.json").read_text())["state"] == "finished"
    assert not list((tmp_path / "metrics").glob("*.tmp"))


def test_output_limit_is_16384():
    """max_output_tokens raised from 4096 (reasoning used the whole budget in the aborted first attempt)."""
    import yaml
    assert yaml.safe_load((ROOT / "config/sm4_md5.yaml").read_text())["max_output_tokens"] == 16384


def test_openrouter_sends_model_routing(rl, monkeypatch):
    """A model's config `routing` goes to OpenRouter as `provider`; without it, no `provider` field is sent."""
    sent = []

    class R:
        status_code, content = 200, b"x"
        def json(self):
            return {"choices": [{"message": {"content": "{}"}, "finish_reason": "stop"}], "usage": {}}

    monkeypatch.setattr(rl.requests, "post", lambda url, json, **k: sent.append(json) or R())
    monkeypatch.setattr(rl, "api_key", lambda p: ("K", "k"))
    rl.call_openrouter("m", "p", {"ignore": ["Relace"]})
    rl.call_openrouter("m", "p")
    assert sent[0]["provider"] == {"ignore": ["Relace"]} and "provider" not in sent[1]


def test_openrouter_system_prompt_only_when_set(rl, monkeypatch):
    """No system message by default; a model's `system_prompt` goes first as a system message."""
    sent = []

    class R:
        status_code, content = 200, b"x"
        def json(self):
            return {"choices": [{"message": {"content": "{}"}, "finish_reason": "stop"}], "usage": {}}

    monkeypatch.setattr(rl.requests, "post", lambda url, json, **k: sent.append(json) or R())
    monkeypatch.setattr(rl, "api_key", lambda p: ("K", "k"))
    rl.call_openrouter("m", "p")
    rl.call_openrouter("m", "p", None, "S")
    assert sent[0]["messages"] == [{"role": "user", "content": "p"}]
    assert sent[1]["messages"] == [{"role": "system", "content": "S"}, {"role": "user", "content": "p"}]


def test_only_opus_has_a_system_prompt():
    """The system prompt is set for Claude_Opus_5 only; every other model's request is unchanged."""
    cfg = __import__("yaml").safe_load((ROOT / "config/sm4_md5.yaml").read_text())
    assert [m["label"] for m in cfg["models"] if m.get("system_prompt")] == ["Claude_Opus_5"]


# ---------------------------------------------------------------- MD5_real baseline (added 2026-12-09)

def test_md5_reference_is_configured():
    """MD5_real is built from its own folder (references) and is one of the programs."""
    cfg = __import__("yaml").safe_load((ROOT / "config/sm4_md5.yaml").read_text())
    assert cfg["references"] == ["MD5_real"]
    assert cfg["programs"][-1] == "MD5_real_O3" and cfg["programs"][:5] == PROGRAMS
    assert (ROOT / "MD5_real/Makefile").is_file() and (ROOT / "embench_iot/src/md5.c").is_file()


def test_select_rows_filters_programs_then_limits(rl):
    rows = [{"program": p, "file": f"{p}__{i}"} for p in ("SM4_real_O3", "MD5_real_O3") for i in range(3)]
    assert [r["file"] for r in rl.select_rows(rows, "MD5_real_O3", None)] == [f"MD5_real_O3__{i}" for i in range(3)]
    assert [r["file"] for r in rl.select_rows(rows, None, 2)] == ["SM4_real_O3__0", "SM4_real_O3__1"]
    assert len(rl.select_rows(rows, "SM4_real_O3,MD5_real_O3", None)) == 6
    assert rl.select_rows(rows, "MD5_real_O3", 1) == [rows[3]]


def test_claude_models_single_run():
    cfg = __import__("yaml").safe_load((ROOT / "config/sm4_md5.yaml").read_text())
    claude = {m["label"]: m for m in cfg["models"] if m["family"] == "Claude"}
    assert set(claude) == {"Claude_Haiku_4.5", "Claude_Sonnet_5", "Claude_Opus_5"}
    assert all(m["runs"] == 1 and m["provider"] == "openrouter" for m in claude.values())


ALGO_NAMES = re.compile(r"md5|sms4|sm4|lucifer|sbox|@[A-Za-z][A-Za-z0-9_]*_at_[0-9a-f]+", re.I)


def test_stripped_inputs_and_prompts_carry_no_algorithm_name():
    """Every stripped input (asm, IR) and stripped prompt, for every program incl. MD5_real: no algorithm name
    (also not in embedded strings such as source paths) and no RetDec crypto label."""
    files = [*(ROOT / "data/asm/stripped").glob("*.s"), *(ROOT / "data/ir/stripped").glob("*.ll"),
             *(ROOT / "prompts").glob("*__*_stripped__*.txt")]
    assert any("MD5_real_O3" in f.name for f in files)
    hits = {f.name: m.group(0) for f in files if (m := ALGO_NAMES.search(f.read_text()))}
    assert not hits, hits


def test_openrouter_gemini_models_single_run():
    cfg = __import__("yaml").safe_load((ROOT / "config/sm4_md5.yaml").read_text())
    g = {m["label"]: m for m in cfg["models"] if m["family"] == "Gemini" and m["provider"] == "openrouter"}
    assert {k: v["model_id"] for k, v in g.items()} == {"Gemini_3.5_Flash": "google/gemini-3.5-flash",
                                                         "Gemini_3.1_Pro": "google/gemini-3.1-pro-preview"}
    assert all(v["runs"] == 1 for v in g.values())
