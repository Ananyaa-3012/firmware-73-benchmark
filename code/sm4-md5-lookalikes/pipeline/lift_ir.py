#!/usr/bin/env python3
"""Lift every binary in data/bin/ to LLVM IR with RetDec v5.0 (the 73-benchmark's tool and command):
data/ir/<unstripped|stripped>/<PROGRAM>.ll. Needs only pyyaml (any env that has it)."""
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml
import re

sys.path.insert(0, str(Path(__file__).resolve().parent))               # lets us import functions.py (same folder)
from functions import our_functions

# ---- settings: experiment folder, config, data folder, RetDec program
ROOT = Path(__file__).resolve().parents[1]                              # code/sm4-md5-lookalikes/
CFG = yaml.safe_load((ROOT / "config" / "sm4_md5.yaml").read_text())
DATA = ROOT / CFG["data_dir"]                                           # data/ (bin/ in, ir/ out)
RETDEC = CFG["retdec_bin"]                                              # ~/opt/retdec/bin/retdec-decompiler
KINDS = ["unstripped", "stripped"]
TIMEOUT_S = CFG["retdec_timeout_s"]                                    # kill RetDec after this long on one binary


META_REF = re.compile(r", !insn\.addr !\d+")                           # per-instruction address tag
# RetDec's crypto-constant scanner names some globals after the algorithm it thinks it recognised, e.g.
# @SMS4_sbox_at_7020 (the real S-box) or @Lucifer__outerbridge__DFLTKY_at_3090 (a false match on main's test key).
# In stripped IR these labels are replaced by RetDec's own neutral style, @global_var_<address>.
CRYPTO_LABEL = re.compile(r"@(?!global_var_)[A-Za-z][A-Za-z0-9_]*_at_([0-9a-f]+)\b")


def clean_ir(text: str, keep: dict, neutral_names: bool = False) -> str:
    """Remove what carries no algorithm content from RetDec's IR; keep everything from our source code.

    Removed:
      - functions that are not ours: compiler start-up code (_init, _fini, entry_point/_start, frame_dummy,
        register_tm_clones, …) and PLT stubs — every `define … @name(` block whose name is not in `keep`;
      - the `!insn.addr` metadata: the `, !insn.addr !N` tag at the end of each instruction and the table of
        `!N = !{i64 …}` lines (instruction-address bookkeeping, ~39% of the file).
    Kept untouched: every global (`@…`: S-box tables, constants), every `declare` line, and all our functions
    (main and every sms4_* function, including dead ones).
    RetDec names functions by symbol in unstripped binaries (sms4_encrypt) and by address in stripped ones
    (function_2de0, the same hex as nm), so both forms are accepted.
    neutral_names=True (stripped IR): RetDec's crypto-signature labels (CRYPTO_LABEL) become @global_var_<address>,
    so the stripped view carries no algorithm names; the bytes of the tables are unchanged.
    """
    keep_names = set(keep.values()) | {f"function_{a:x}" for a in keep}
    out, skipping = [], False
    for line in text.splitlines():
        if line.startswith("define "):                                  # a function starts here
            name = line.split("@", 1)[1].split("(", 1)[0]
            skipping = name not in keep_names
        if skipping:                                                    # inside a function we drop
            if line == "}":
                skipping = False                                        # its closing brace ends the skip
            continue
        if re.match(r"^!\d+ = ", line):                                 # metadata table line
            continue
        line = META_REF.sub("", line)                                   # drop the address tag, keep the instruction
        if neutral_names:
            line = CRYPTO_LABEL.sub(r"@global_var_\1", line)            # @SMS4_sbox_at_7020 -> @global_var_7020
        out.append(line)
    return "\n".join(out) + "\n"



def lift(binary: Path, kind: str) -> Path:
    """Lift one binary with RetDec into data/ir/<kind>/<name>.ll (cleaned by clean_ir); return the path.

    Runs exactly the benchmark's command, `retdec-decompiler <binary> -o <tmp>/out.c`, on a COPY of the
    binary in a fresh temporary folder; asking for out.c makes RetDec also keep out.ll (the IR we want).
    If RetDec fails or writes no out.ll, its messages are saved to data/ir/<kind>/<name>.retdec.log and the
    script stops. Our function list comes from the unstripped twin. Writes to .ll.tmp and renames
    (all-or-nothing).
    """
    out = DATA / "ir" / kind / f"{binary.name}.ll"
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:                          # RetDec's out.* files stay in here
        work = Path(tmp) / binary.name
        shutil.copy2(binary, work)                                      # RetDec never touches the original
        res = subprocess.run([RETDEC, str(work), "-o", str(Path(tmp) / "out.c")],
                             capture_output=True, text=True, timeout=TIMEOUT_S)
        ll = Path(tmp) / "out.ll"
        if res.returncode != 0 or not ll.is_file():
            log = out.with_suffix(".retdec.log")
            log.write_text(res.stdout + res.stderr)
            sys.exit(f"RetDec failed on {kind}/{binary.name} (exit {res.returncode}); log: {log}")
        keep = our_functions(DATA / "bin" / "unstripped" / binary.name)    # {address: name} of our functions
        tmp_out = out.with_suffix(".ll.tmp")
        tmp_out.write_text(clean_ir(ll.read_text(), keep, neutral_names=(kind == "stripped")))
        tmp_out.replace(out)                                            # all-or-nothing write
    return out

def main() -> int:
    """Lift all binaries in data/bin/{unstripped,stripped}/ (the config's programs) and print one line per file.

    Stops with a message if RetDec is not where the config says, or if nothing has been built. Each output
    line shows the file size and its first line, which should be RetDec's `source_filename = "test"`.
    """
    if not Path(RETDEC).is_file():
        sys.exit(f"RetDec not found at {RETDEC} (config: retdec_bin)")
    bins = [(kind, DATA / "bin" / kind / name) for kind in KINDS for name in CFG["programs"]
            if (DATA / "bin" / kind / name).is_file()]          # the config's programs (SM4_* and MD5_real)
    if not bins:
        sys.exit(f"no binaries in {DATA / 'bin'} - build first")
    for kind, binary in bins:
        out = lift(binary, kind)
        first = out.read_text().splitlines()[0]
        print(f"OK  {kind:<10} {binary.name:<16} {out.stat().st_size:>8} bytes  [{first}] -> {out.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
