#!/bin/bash
# Lean 4.36.0 and stock Python >=3.9. Uses the included source snapshot
# unless supplied with the worktree directory and the v6 checkout.
set -eu -o pipefail
here=$(cd "$(dirname "$0")" && pwd)
wt=$(cd "${1:-$here/input}" && pwd)
core=$(cd "${2:-$here/input}/core" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$wt/minimum-recovery/witness"
export LEAN_PATH="$work"
lean --version
compile() {
  local root=$1 file=$2
  mkdir -p "$work/$(dirname "$file")"
  local strict=true
  # Compile the unmodified v6 library with standard Lean warnings. Keep new files strict.
  if [ "$root" = "$core" ]; then strict=false; fi
  lean -j2 -DwarningAsError="$strict" --root="$root" -o "$work/$file.olean" "$root/$file.lean" > "$work/$file.log" || { cat "$work/$file.log"; exit 1; }
  if [ "$strict" = false ]; then sed "s|$root/||g" "$work/$file.log"; fi
  echo "Checked $file"
  if grep -Eq 'sorryAx|_native\.' "$work/$file.log"; then cat "$work/$file.log"; exit 1; fi
}
for src in ../recursive-otherness/Terms ../identity/Identity ../origin/Origin ../origin/Span Family Cells ../relation/OneCell; do
  compile "$(cd "$(dirname "$src")" && pwd)" "$(basename "$src")"
done
for src in Sign Root Gates Common Reciprocity Symmetry Ports Encoding Queries Pauli Interface; do
  compile "$here" "$src"
done
for src in Gauss HarmonicQuadruple BinaryForm Traceless SharedPort PortCrossRatio ComplexChange Hermitian; do
  compile "$core" "ObeliskV6/Forms/$src"
done
compile "$here" V6
for src in Sign Root Gates Common Reciprocity Symmetry Ports Encoding Queries Pauli Interface V6; do cat "$work/$src.log"; done
cd "$here"
for test in cycle gate_check common_check root_count linear_check solver_check verify threshold; do python3 -B "$test.py"; done
