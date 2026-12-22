#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
if [ "$#" -gt 0 ]; then
  cd "$1"
elif [ -f "$here/../../../obelisk-v6/lean-toolchain" ]; then
  cd "$here/../../../obelisk-v6"
else
  cd "$here"
fi
lean --version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
for src in ../recursive-otherness/Terms ../identity/Identity Origin Presentations Span Anchors Parity Threshold Six; do
  dir=$(cd "$here/$(dirname "$src")" && pwd)
  name=$(basename "$src")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 -B "$here/verify.py" > "$work/verify.log"
diff -u "$here/verify.log" "$work/verify.log"
echo "All nine modules and the finite enumeration passed."
