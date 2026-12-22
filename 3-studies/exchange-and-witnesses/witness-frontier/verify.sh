#!/bin/bash
# From an extracted package run bash verify.sh. To use live sources pass
# the obelisk-v6-wt path. Uses a temporary module store throughout.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
wt=$(cd "${1:-$here/input}" && pwd)
prev="$here/input"
if [ "$#" -gt 0 ]; then prev="$wt/witness-scalar"; fi
prior="$here/sources"
if [ "$#" -gt 0 ]; then
  prior="$wt/witness-composition"
  cmp "$here/input/directions.py" "$prior/directions.py"
fi
cache=$(mktemp -d)
trap 'rm -rf "$cache"' EXIT
export LEAN_PATH="$cache"
cd "$wt/minimum-recovery/witness"
lean --version
compile() {
  local dir src
  dir=$(cd "$(dirname "$1")" && pwd)
  src=$(basename "$1")
  lean -j2 -DwarningAsError=true --root="$dir" -o "$cache/$src.olean" "$dir/$src.lean" > "$cache/$src.log" || { cat "$cache/$src.log"; exit 1; }
  if grep -Eq 'sorryAx|_native\.' "$cache/$src.log"; then cat "$cache/$src.log"; exit 1; fi
  echo "Checked $src"
}
for spec in ../recursive-otherness/Terms ../identity/Identity ../origin/Origin ../origin/Span Family Cells ../relation/OneCell; do compile "$spec"; done
for mod in Sign Root Gates; do compile "$prev/$mod"; done
for mod in Glue Phase Weyl; do compile "$prior/$mod"; done
for mod in Transport Registers Compact Sector Reversal Isometry; do compile "$here/$mod"; cat "$cache/$mod.log"; done
cd "$here"
for test in selection reciprocal gates sectors frontier_check compiler_check from_names; do python3 -B "$test.py"; done
