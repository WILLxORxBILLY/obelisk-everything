#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here"
project=${1:-"$here/../../../obelisk-v6"}
packages="$project/.lake/packages"
if [[ ! -f "$packages/mathlib/.lake/build/lib/lean/Mathlib/Tactic/Ring.olean" ]]; then
  echo "Pass the path to a Lean 4.36 project with a built Mathlib package." >&2
  exit 1
fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$(echo "$packages"/*/.lake/build/lib/lean | tr ' ' ':')"
modules=(../balance/Spread ../balance/Cube ../balance/Fourier ../balance/Criterion Gap Orientation Boundary Dissent Anchor Orthogonal Partners)
lean --version
for src in "${modules[@]}"; do
  dir=$(cd "$(dirname "$src")" && pwd)
  name=$(basename "$src")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
for check in verify second kernel; do
  python3 -B "$here/$check.py" > "$work/$check.log"
  diff -u "$here/$check.log" "$work/$check.log"
done
echo "Passed ${#modules[@]} Lean modules and 3 finite checks."
