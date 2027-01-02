#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$here/../../../obelisk-v6}"
git rev-parse HEAD
lean --version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for mod in Terms Readings Substitution Classify Internal Local Reversal Cell; do
  echo "Checking $mod"
  lean -j2 -DwarningAsError=true --root="$here" -o "$work/$mod.olean" "$here/$mod.lean" | tee "$work/$mod.log"
  if grep -q 'sorryAx' "$work/$mod.log"; then exit 1; fi
done
echo 'All eight modules passed.'
