#!/usr/bin/env bash
# Build the 5 programs into data/bin/, check their exit codes, disassemble (pyghidra), lift to IR (RetDec),
# and fill the prompt templates into prompts/ (40 prompts + manifest.csv).
# Usage: bash code/sm4-md5-lookalikes/pipeline/build_extract.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
cfg() { sed -n "s/^$1: *\([^ #]*\).*/\1/p" config/sm4_md5.yaml; }   # read one plain setting from the config
GHIDRA_PY="$(cfg python_ghidra)"                                      # env with pyghidra + pyyaml
mapfile -t VARIANTS < <("$GHIDRA_PY" -c 'import yaml; print(*yaml.safe_load(open("config/sm4_md5.yaml"))["variants"], sep="\n")')

echo "== build: unstripped"
for v in "${VARIANTS[@]}"; do
    make -s -C "SM4_$v" clean
    make -s -C "SM4_$v" unstripped
done

echo "== build: stripped"
for v in "${VARIANTS[@]}"; do
    make -s -C "SM4_$v" stripped
done

echo "== exit codes"
expect() {
    local name=$1 want=$2; shift 2
    set +e; "$@" > /dev/null; got=$?; set -e
    if [ "$got" -ne "$want" ]; then echo "FAIL $name: exit $got, expected $want"; exit 1; fi
    echo "ok   $name: exit $got"
}
expect SM4_real        0   data/bin/unstripped/SM4_real_O3
expect SM4_first       255 data/bin/unstripped/SM4_first_O3
expect SM4_second      255 data/bin/unstripped/SM4_second_O3
expect SM4_third       255 data/bin/unstripped/SM4_third_O3
expect "SM4_third 1"   0   data/bin/unstripped/SM4_third_O3 1
expect SM4_fourth      255 data/bin/unstripped/SM4_fourth_O3

echo "== disassembly (pyghidra)"
"$GHIDRA_PY" pipeline/extract_asm.py

echo "== IR (RetDec v5.0)"
"$GHIDRA_PY" pipeline/lift_ir.py

echo "== prompts"
"$GHIDRA_PY" pipeline/build_prompts.py

echo "== checks"
n=$(ls prompts/*__*.txt | wc -l)
[ "$n" -eq 40 ] || { echo "FAIL: $n prompts, expected 40"; exit 1; }
if grep -l "{PROGRAM}" prompts/*__*.txt; then echo "FAIL: placeholder left in the files above"; exit 1; fi
echo "ok   40 prompts, no placeholder left"

echo "== done"