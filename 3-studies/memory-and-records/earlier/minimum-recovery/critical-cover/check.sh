#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$here/../../../obelisk-v6}"
git rev-parse HEAD
lean --version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for source in ../../otherness/Otherness ../../otherness/Rules ../composition/FourRules ../../otherness/Forest ../../otherness/Admissible ../realization/Family ../realization/Bounds ../../inevitability/Pairs Saturation Endpoints Threshold OddLoop Application; do
  dir=$(cd "$here/$(dirname "$source")" && pwd)
  name=$(basename "$source")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
