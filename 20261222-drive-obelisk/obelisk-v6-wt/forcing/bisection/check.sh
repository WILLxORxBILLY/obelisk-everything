#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$HOME/Developer/obelisk-v6"}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for m in Bit Orbit Records Infinite Counting Parity Word Sum Swap; do
  printf '\nChecking %s\n' "$m"
  lean -j1 -DwarningAsError=true --root="$here" -o "$work/$m.olean" "$here/$m.lean" | tee "$work/$m.log"
  if grep -q 'sorryAx' "$work/$m.log"; then exit 1; fi
done
printf '\nSupplementary exact checks\n'
python3 "$here/verify.py"
printf '\nClean replay passed.\n'
