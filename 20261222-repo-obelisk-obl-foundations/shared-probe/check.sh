#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
root=${1:-"$here/../../obelisk-v6"}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
lean --version
files=(input/Terms input/Identity input/Origin input/Span input/Anchors input/OneBit input/Recovery)
if [[ "$root" == "--portable" ]]; then
  echo "Portable check using the eight definitions in input/Native.lean"
  files+=(input/Native)
  sed 's/^import ObeliskV6.Bridges.RefinementTable$/import Native/' Charge.lean > "$work/Charge.lean"
else
  echo "Native v6 replay"
  git -C "$root" rev-parse HEAD
  export LEAN_PATH="$work:$root/.lake/build/lib/lean"
  cmp input/Recovery.lean "$root/core/Obelisk/Recovery.lean"
  cmp input/Terms.lean ../minimum-recovery/recursive-otherness/Terms.lean
  cmp input/OneBit.lean ../minimum-recovery/composition/OneBit.lean
  cmp input/Identity.lean ../minimum-recovery/identity/Identity.lean
  for f in Origin Span Anchors; do cmp "input/$f.lean" "../minimum-recovery/origin/$f.lean"; done
  grep -E '^(abbrev|def) ' input/Native.lean | while read -r statement; do
    grep -Fqx "$statement" "$root/core/ObeliskV6/Cocycles/Z2xZ2.lean" "$root/core/ObeliskV6/Bridges/RefinementTable.lean"
  done
  echo "All local inputs and eight native definitions match."
fi
files+=(Access Ports Rigidity AnchorBit Translate Paths Charge Rate Forced Selection Uniform Shift Schedule Example)
for file in "${files[@]}"; do
  name=${file##*/}
  dir=$(dirname "$file")
  if [[ "$root" == "--portable" && "$name" == Charge ]]; then dir=$work; fi
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 -B verify.py > "$work/verify.log"
diff -u verify.log "$work/verify.log"
echo "PASS. ${#files[@]} modules and independent finite controls."
