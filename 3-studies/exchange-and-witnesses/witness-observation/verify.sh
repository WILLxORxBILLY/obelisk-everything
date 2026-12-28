#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cache=$(mktemp -d)
trap 'rm -rf "$cache"' EXIT
export LEAN_PATH="$cache"
cd "$here"
base="$here/input"
if [ "$#" -gt 0 ]; then
  root=$(cd "$1" && pwd)
  for mod in Compact Registers Transport; do cmp "input/$mod.lean" "$root/witness-frontier/$mod.lean"; done
  for mod in Sign Root Symmetry; do cmp "input/$mod.lean" "$root/witness-scalar/$mod.lean"; done
  cmp input/directions.py "$root/witness-composition/directions.py"
  cmp input/Glue.lean "$root/witness-composition/Glue.lean"
  for mod in input/minimum-recovery/*/*.lean; do cmp "$mod" "$root/${mod#input/}"; done
fi
lean --version
build() {
  local src=$1 name dir
  name=$(basename "$src")
  dir=$(dirname "$src")
  lean -DwarningAsError=true --root="$dir" -o "$cache/$name.olean" "$src.lean" > "$cache/$name.log" || { cat "$cache/$name.log"; exit 1; }
  if grep -Eq 'sorryAx|_native\.' "$cache/$name.log"; then cat "$cache/$name.log"; exit 1; fi
  echo "Checked $name"
  if [[ $dir == "$here" ]]; then cat "$cache/$name.log"; fi
}
for mod in recursive-otherness/Terms identity/Identity origin/Origin origin/Span witness/Family witness/Cells relation/OneCell; do build "$base/minimum-recovery/$mod"; done
for mod in Sign Root Symmetry Glue Transport Registers Compact; do build "$base/$mod"; done
for mod in Observation Models Renaming; do build "$here/$mod"; done
python3 -B check.py
