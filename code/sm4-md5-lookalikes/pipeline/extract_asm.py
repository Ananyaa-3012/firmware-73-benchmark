#!/usr/bin/env python3
"""Disassemble every binary in data/bin/ with Ghidra (via pyghidra) into one text file per binary:
data/asm/<unstripped|stripped>/<PROGRAM>.s. Run in the conda env `ghidra`."""
import os
import sys
import tempfile
from pathlib import Path

import yaml
sys.path.insert(0, str(Path(__file__).resolve().parent))               # lets us import functions.py (same folder)
from functions import our_functions



# ---- settings: experiment folder, config, data folder
ROOT = Path(__file__).resolve().parents[1]                              # code/sm4-md5-lookalikes/
CFG = yaml.safe_load((ROOT / "config" / "sm4_md5.yaml").read_text())
DATA = ROOT / CFG["data_dir"]                                           # data/ (bin/ in, asm/ out)
KINDS = ["unstripped", "stripped"]

# ---- start Ghidra: pyghidra finds Ghidra through GHIDRA_INSTALL_DIR, which must be set BEFORE the import
os.environ["GHIDRA_INSTALL_DIR"] = CFG["ghidra_install_dir"]
import pyghidra
pyghidra.start()                                                        # launches Ghidra headless (once per run)

def disassemble(program, keep: dict):
    """Return the disassembly of OUR functions in one analysed Ghidra program, as text.

    Keeps a function only if its start address is in `keep` (from functions.our_functions: main and every
    sms4_* function, including dead and never-called ones); drops libc imports, PLT stubs (isExternal /
    isThunk) and compiler start-up code (_init, _start, frame_dummy, …).
    Ghidra loads these programs at image base 0x100000, while nm addresses start at 0, so the image base is
    subtracted before the comparison.
    Format: one block per function, `<name>:` then one line per instruction
    (`    <address>  <mnemonic padded to 8><operands>`, lower case); blocks separated by a blank line, in
    address order. Stripped binaries keep Ghidra's FUN_<address> names.
    """
    listing = program.getListing()
    base = program.getImageBase().getOffset()                           # 0x100000 for these binaries
    blocks = []
    for func in program.getFunctionManager().getFunctions(True):        # True = increasing address order
        if func.isExternal() or func.isThunk():                         # libc imports / PLT stubs
            continue
        if func.getEntryPoint().getOffset() - base not in keep:         # not from our source files
            continue
        lines = [f"{func.getName()}:"]
        for ins in listing.getInstructions(func.getBody(), True):
            addr = ins.getAddress().toString()
            mnem = ins.getMnemonicString().lower()
            ops = ", ".join(ins.getDefaultOperandRepresentation(i).lower()
                            for i in range(ins.getNumOperands()))
            lines.append(f"    {addr}  {mnem:<8}{ops}")
        blocks.append("\n".join(lines))
    return "\n\n".join(blocks) + "\n"


def add_missing_functions(flat_api, keep: dict) -> int:
    """Create a Ghidra function at every address in `keep` that Ghidra's analysis did not find; return how many.

    Why: in a stripped binary Ghidra only finds functions reachable from the program start, so dead code
    (SM4_second's real SM4) and functions main never calls (sms4_set_decrypt_key, sms4_init_sbox32) are
    missed. Their addresses are known from the unstripped twin (strip never moves code), so they are
    disassembled and turned into functions here (default name FUN_<address>, which reveals nothing).
    Changes to a Ghidra program must happen inside a transaction; pyghidra.transaction opens one and commits
    it at the end of the block (or rolls it back on an error). Unstripped binaries normally need 0 additions.
    """
    program = flat_api.getCurrentProgram()
    base = program.getImageBase().getOffset()
    space = program.getAddressFactory().getDefaultAddressSpace()
    added = 0
    with pyghidra.transaction(program, "add functions from unstripped symbol table"):
        for offset in sorted(keep):
            addr = space.getAddress(base + offset)                      # nm address -> Ghidra address
            if program.getFunctionManager().getFunctionAt(addr) is None:
                flat_api.disassemble(addr)                              # bytes -> instructions
                flat_api.createFunction(addr, None)                     # instructions -> function (default name)
                added += 1
    return added


def extract(binary: Path, kind: str, project_dir: str) -> tuple[Path, int]:
    """Disassemble one binary into data/asm/<kind>/<name>.s; return (output path, functions added).

    Steps: take our function addresses from the UNSTRIPPED twin (same name in data/bin/unstripped/), import
    and auto-analyse the binary in a throwaway Ghidra project (project name unique per binary and kind,
    since stripped and unstripped share a file name), add the functions Ghidra missed, write the text.
    Writes to .s.tmp and renames, so a crash never leaves a half-written .s.
    """
    out = DATA / "asm" / kind / f"{binary.name}.s"
    out.parent.mkdir(parents=True, exist_ok=True)
    keep = our_functions(DATA / "bin" / "unstripped" / binary.name)    # {address: name} of our functions
    with pyghidra.open_program(str(binary), project_location=project_dir,
                               project_name=f"{binary.name}_{kind}", analyze=True) as flat_api:
        added = add_missing_functions(flat_api, keep)
        text = disassemble(flat_api.getCurrentProgram(), keep)
    tmp = out.with_suffix(".s.tmp")
    tmp.write_text(text)
    tmp.replace(out)                                                    # all-or-nothing write
    return out, added


def main() -> int:
    """Disassemble all binaries in data/bin/{unstripped,stripped}/ (the config's programs) and print one line per file.

    Stops with a message if nothing has been built. Ghidra's project files live in a temporary folder that
    is deleted at the end, so nothing Ghidra-specific ends up in the repo.
    """
    bins = [(kind, DATA / "bin" / kind / name) for kind in KINDS for name in CFG["programs"]
            if (DATA / "bin" / kind / name).is_file()]          # the config's programs (SM4_* and MD5_real)
    if not bins:
        sys.exit(f"no binaries in {DATA / 'bin'} - run make in each SM4_<v> folder first")
    with tempfile.TemporaryDirectory() as project_dir:
        for kind, binary in bins:
            out, added = extract(binary, kind, project_dir)
            n = out.read_text().count(":\n")                            # one "<name>:" header per function
            print(f"OK  {kind:<10} {binary.name:<16} {n:>3} functions (+{added} added) -> {out.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
