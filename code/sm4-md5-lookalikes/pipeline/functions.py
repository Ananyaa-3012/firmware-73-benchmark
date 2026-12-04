"""Which functions belong to OUR source code (kept in the prompts) vs. compiler start-up code (dropped).
Addresses come from the unstripped binary's symbol table; strip never moves code, so the same addresses
identify the same functions in the stripped twin."""
import subprocess
from pathlib import Path

STARTUP = {"_init", "_fini", "_start", "deregister_tm_clones", "register_tm_clones",
           "__do_global_dtors_aux", "frame_dummy"}


def our_functions(unstripped_bin: Path) -> dict:
    out = subprocess.run(["nm", "--defined-only", str(unstripped_bin)],
                         capture_output=True, text=True, check=True).stdout
    keep = {}
    for line in out.splitlines():
        parts = line.split()
        if len(parts) == 3 and parts[1] in ("T", "t") and parts[2] not in STARTUP:
            keep[int(parts[0], 16)] = parts[2]
    return keep

