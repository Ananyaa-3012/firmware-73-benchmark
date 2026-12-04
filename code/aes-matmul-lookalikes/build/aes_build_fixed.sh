#!/usr/bin/env bash
# Build the macro-fixed AES variants (AES_first_fixed, AES_second_fixed) with exactly the recipe of
# Firmware_AES_Matmul/scripts/compiling.sh, into a separate folder so the existing build is never touched.
# The fixed sources differ from AES_first.c / AES_second.c only in the _Wi_KEY_P_ macro (brackets added).
#
# Usage (from anywhere):  bash code/aes-matmul-lookalikes/build/aes_build_fixed.sh [program ...]     (default: all fixed programs)
set -euo pipefail
AM=/home/ananyaa/Research/firmware/Firmware_AES_Matmul
OUT=$AM/data_fixed
PY=${PY:-$HOME/miniconda3/envs/firmware/bin/python}
cd "$AM"
declare -A SOURCES=(
  [AES_first_fixed]="AES_first_fixed"                       # self-contained, like AES_first
  [AES_second_fixed]="AES_second_fixed aes_key_schedule"    # like AES_second
  [AES_third_fixed]="AES_third_fixed aes_key_schedule"      # like AES_third
)
if [ $# -gt 0 ]; then PROGRAMS=("$@"); else PROGRAMS=("${!SOURCES[@]}"); fi
UNSTRIPPED_FLAGS=(-g)
STRIPPED_FLAGS=(-fno-ident -fno-asynchronous-unwind-tables)
for d in ir asm; do for v in unstripped stripped; do mkdir -p "$OUT/$d/$v" "$OUT/wholefile/$d/$v"; done; done
mkdir -p "$OUT/bin/unstripped" "$OUT/bin/stripped"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
optimised_bc() {
  local algo=$1 variant=$2 flags bcs=()
  if [ "$variant" = unstripped ]; then flags=("${UNSTRIPPED_FLAGS[@]}"); else flags=("${STRIPPED_FLAGS[@]}"); fi
  for f in ${SOURCES[$algo]}; do
    clang -O3 "${flags[@]}" -emit-llvm -c -Wno-everything "source/$f.c" -o "$build/${algo}_${variant}_$f.bc"
    bcs+=("$build/${algo}_${variant}_$f.bc")
  done
  llvm-link "${bcs[@]}" -o "$build/${algo}_${variant}_linked.bc"
  opt -O3 "$build/${algo}_${variant}_linked.bc" -o "$build/${algo}_${variant}.bc"
}
dis_clean() { llvm-dis "$1" -o - | sed -e '/^; ModuleID = /d' -e '/^source_filename = /d'; }
for algo in "${PROGRAMS[@]}"; do
  for variant in unstripped stripped; do
    optimised_bc "$algo" "$variant"
    llvm-dis "$build/${algo}_${variant}.bc" -o - \
      | sed "1s|^; ModuleID = .*|; ModuleID = 'merged_${variant}_opt.bc'|" > "$OUT/ir/$variant/${algo}_${variant}.ll"
    llc -O3 "$build/${algo}_${variant}.bc" -o "$OUT/asm/$variant/${algo}_${variant}.s"
  done
  m="$build/${algo}_stripped.bc"
  dis_clean "$m" > "$OUT/wholefile/ir/unstripped/${algo}.ll"
  opt -passes='internalize,strip' -internalize-public-api-list=main "$m" -o "$build/${algo}_nonames.bc"
  dis_clean "$build/${algo}_nonames.bc" > "$OUT/wholefile/ir/stripped/${algo}.ll"
  llc -O3 --relocation-model=pic "$m" -o "$build/${algo}_pic.s"
  clang "$build/${algo}_pic.s" -o "$OUT/bin/unstripped/${algo}"
  strip --strip-all -o "$OUT/bin/stripped/${algo}" "$OUT/bin/unstripped/${algo}"
  "$PY" scripts/disasm_elf.py --unstripped "$OUT/bin/unstripped/${algo}" --stripped "$OUT/bin/stripped/${algo}" \
    --out-unstripped "$OUT/wholefile/asm/unstripped/${algo}.s" --out-stripped "$OUT/wholefile/asm/stripped/${algo}.s"
done
echo "built: ${PROGRAMS[*]} -> $OUT"
