#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$here/input}/minimum-recovery/witness"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
lean --version
for src in ../recursive-otherness/Terms ../identity/Identity ../origin/Origin Family Cells ../relation/OneCell "$here/Sign" "$here/Root"; do
  dir=$(cd "$(dirname "$src")" && pwd)
  name=$(basename "$src")
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" > "$work/$name.log" || { cat "$work/$name.log"; exit 1; }
  echo "Checked $name"
  if grep -q sorryAx "$work/$name.log"; then exit 1; fi
done
cat "$work/Sign.log" "$work/Root.log"
