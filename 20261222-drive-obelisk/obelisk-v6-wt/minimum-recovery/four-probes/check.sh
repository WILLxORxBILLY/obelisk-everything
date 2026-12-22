#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here"
project=${1:-"$here/../../../obelisk-v6"}
packages="$project/.lake/packages"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
lean --version
check_module() {
  src=$(cd "$(dirname "$1")" && pwd)
  name=$(basename "$1" .lean)
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$src" -o "$work/$name.olean" "$src/$name.lean" | tee "$work/$name.log"
  if grep -q "sorryAx" "$work/$name.log"; then exit 1; fi
}
check_module Four.lean
if [[ ! -f "$packages/mathlib/.lake/build/lib/lean/Mathlib/Tactic/Ring.olean" ]]; then
  echo "Pass a Lean 4.36 project containing built Mathlib as argument." >&2
  exit 1
fi
export LEAN_PATH="$work:$(echo "$packages"/*/.lake/build/lib/lean | tr ' ' ':')"
for mod in ../balance/Spread ../balance/Cube ../balance/Fourier ../balance/Criterion Three Instance Linear Control Width; do
  check_module "$mod.lean"
done
python3 -B verify.py > "$work/verify.log"
diff -u verify.log "$work/verify.log"
python3 -B widths.py > "$work/widths.log"
diff -u widths.log "$work/widths.log"
echo "Passed six new modules, four dependencies and two finite audits."
