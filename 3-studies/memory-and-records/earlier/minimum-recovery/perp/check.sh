#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$here/../../../obelisk-v6}"
git rev-parse HEAD
lean --version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$here/../falsification/build:$here/../reverse/build:$here/../entropy/build:$here/../tie/build:$here/../from-otherness/build:$here/../otherness/build:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for name in Perp Directions; do
  lean -j2 -DwarningAsError=true --root="$here" -o "$work/$name.olean" "$here/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
