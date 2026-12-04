"""Run each AES Matmul program dynamically and measure how input-bit and key-bit flips spread to the output.

Each program is rebuilt from its 2026-10-26 sources with code/aes-matmul-lookalikes/dynamic/harness.c (the program's own main renamed
away). Before measuring, the build is checked against the shipped binary's output on the fixed vector, and AES_real /
AES_third mode 1 against OpenSSL AES-128. Writes <out_dir>/dynamic_results.json.

Run from the project root:
    "$RESEARCH_PIPELINE_ENV/bin/python" code/aes-matmul-lookalikes/dynamic/aes_dynamic_measure.py
"""

from __future__ import annotations

import json
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np
import yaml

ROOT = Path(__file__).resolve().parents[3]
CFG = yaml.safe_load((ROOT / "code/aes-matmul-lookalikes/config/aes_dynamic.yaml").read_text())
HARNESS = ROOT / "code/aes-matmul-lookalikes/dynamic/harness.c"


def build(prog, tmp: Path) -> Path:
    src = Path(CFG["source_dir"])
    objs = []
    for f in prog["sources"]:
        o = tmp / f"{prog['name']}_{f}.o"
        subprocess.run([CFG["cc"], *CFG["cflags"], "-Dmain=orig_main", f"-I{src}", "-c", str(src / f"{f}.c"),
                        "-o", str(o)], check=True)
        objs.append(str(o))
    h = tmp / f"{prog['name']}_harness.o"
    flag = ["-DHAS_FLAG"] if "mode" in prog else []
    subprocess.run([CFG["cc"], *CFG["cflags"], *flag, "-c", str(HARNESS), "-o", str(h)], check=True)
    exe = tmp / prog["name"]
    subprocess.run([CFG["cc"], *objs, str(h), "-o", str(exe)], check=True)
    return exe


def shipped_output(name, mode, bin_dir=None):
    """Fixed-vector output of the shipped binary (it prints bytes with %x, so pad each to two digits)."""
    out = subprocess.run([str(Path(bin_dir or CFG["shipped_bin_dir"]) / name)], input=f"{mode}\n" if mode is not None else "",
                         capture_output=True, text=True, timeout=10).stdout
    after = out.split("RESULT", 1)[1]
    return "".join(f"{int(x, 16):02x}" for x in after.split())


def openssl_aes128():
    key, pt = CFG["fixed_key"].encode(), CFG["fixed_plaintext"].encode()
    r = subprocess.run(["openssl", "enc", "-aes-128-ecb", "-nopad", "-K", key.hex()], input=pt, capture_output=True,
                       check=True)
    return r.stdout.hex()


def summarise(block, trials):
    hist = np.array(block["hist"], dtype=float)
    sac = np.array(block["sac"], dtype=float) / trials            # P(output bit j flips | input bit i flipped)
    flips = hist.sum()
    d = np.arange(129)
    mean = (hist * d).sum() / flips
    sd = np.sqrt((hist * (d - mean) ** 2).sum() / flips)
    return {"avalanche": mean / 128, "avalanche_bits_mean": mean, "avalanche_bits_sd": sd,
            "avalanche_se": sd / 128 / np.sqrt(flips), "no_change_rate": hist[0] / flips,
            "dependency_completeness": float((sac > 0).mean()),       # share of the 128x128 bit links ever seen
            "sac_mean_abs_dev": float(np.abs(sac - 0.5).mean()),      # 0 = every link flips half the time
            "hist": block["hist"], "sac": sac.round(4).tolist()}


def main():
    aes = openssl_aes128()
    results = {"config": {k: CFG[k] for k in ("trials", "seed", "cflags", "source_dir")}, "openssl_aes128": aes,
               "programs": {}}
    with tempfile.TemporaryDirectory() as t:
        for prog in CFG["programs"]:
            exe = build(prog, Path(t))
            mode = prog.get("mode")
            args = [str(exe), str(CFG["trials"]), str(CFG["seed"])] + ([str(mode)] if mode is not None else [])
            raw = json.loads(subprocess.run(args, capture_output=True, text=True, check=True).stdout)
            base_name = prog.get("llm_name", prog["name"])
            shipped = shipped_output(base_name, mode, prog.get("shipped_bin_dir"))
            if raw["fixed_vector"] != shipped:
                sys.exit(f"{prog['name']}: our build gives {raw['fixed_vector']}, shipped binary {shipped}")
            results["programs"][prog["name"]] = {
                "llm_name": base_name, "mode": mode, "fixed_vector": raw["fixed_vector"],
                "matches_shipped_binary": True, "equals_aes128": raw["fixed_vector"] == aes,
                "plaintext": summarise(raw["plaintext"], raw["trials"]),
                "key": summarise(raw["key"], raw["trials"])}
            p, k = results["programs"][prog["name"]]["plaintext"], results["programs"][prog["name"]]["key"]
            print(f"{prog['name']:14s} AES-128={raw['fixed_vector'] == aes!s:5s}  plaintext avalanche "
                  f"{p['avalanche']:.3f} (no-change {p['no_change_rate']:.1%}, deps {p['dependency_completeness']:.1%})"
                  f"  key avalanche {k['avalanche']:.3f} (no-change {k['no_change_rate']:.1%}, "
                  f"deps {k['dependency_completeness']:.1%})")
    out = ROOT / CFG["out_dir"] / "dynamic_results.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(results))
    print(f"wrote {out.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
