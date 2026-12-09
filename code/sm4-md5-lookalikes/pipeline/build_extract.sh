#!/usr/bin/env bash
# Build the programs (SM4 variants + reference baselines) into data/bin/, check their exit codes, disassemble (pyghidra), lift to IR (RetDec),
# and fill the prompt templates into prompts/ (programs x 8 prompts + manifest.csv). Prompts that already exist
# must come out byte-identical (checked against the previous manifest), so earlier answers stay valid.
# Usage: bash code/sm4-md5-lookalikes/pipeline/build_extract.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
cfg() { sed -n "s/^$1: *\([^ #]*\).*/\1/p" config/sm4_md5.yaml; }   # read one plain setting from the config
GHIDRA_PY="$(cfg python_ghidra)"                                      # env with pyghidra + pyyaml
mapfile -t FOLDERS < <("$GHIDRA_PY" -c 'import yaml; c = yaml.safe_load(open("config/sm4_md5.yaml")); print(*["SM4_" + v for v in c["variants"]] + c.get("references", []), sep="\n")')

echo "== build: unstripped"
for d in "${FOLDERS[@]}"; do
    make -s -C "$d" clean
    make -s -C "$d" unstripped
done

echo "== build: stripped"
for d in "${FOLDERS[@]}"; do
    make -s -C "$d" stripped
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
expect MD5_real        0   data/bin/unstripped/MD5_real_O3       # Embench self-check passed

echo "== disassembly (pyghidra)"
"$GHIDRA_PY" pipeline/extract_asm.py

echo "== IR (RetDec v5.0)"
"$GHIDRA_PY" pipeline/lift_ir.py

echo "== prompts"
OLD_MANIFEST="$(mktemp)"; [ -f prompts/manifest.csv ] && cp prompts/manifest.csv "$OLD_MANIFEST"
"$GHIDRA_PY" pipeline/build_prompts.py

echo "== checks"
want=$("$GHIDRA_PY" -c 'import yaml; c = yaml.safe_load(open("config/sm4_md5.yaml")); print(len(c["programs"]) * len(c["views"]) * len(c["layers"]))')
n=$(ls prompts/*__*.txt | wc -l)
[ "$n" -eq "$want" ] || { echo "FAIL: $n prompts, expected $want"; exit 1; }
if grep -l "{PROGRAM}" prompts/*__*.txt; then echo "FAIL: placeholder left in the files above"; exit 1; fi
echo "ok   $n prompts, no placeholder left"
# every prompt in the previous manifest must be unchanged (same file, same sha256)
changed=$(awk -F, 'NR==FNR {if (FNR > 1) old[$1] = $6; next} FNR > 1 && ($1 in old) && old[$1] != $6 {print $1}' \
          "$OLD_MANIFEST" prompts/manifest.csv)
rm -f "$OLD_MANIFEST"
[ -z "$changed" ] || { echo "FAIL: these existing prompts changed:"; echo "$changed"; exit 1; }
echo "ok   existing prompts unchanged"

echo "== done"