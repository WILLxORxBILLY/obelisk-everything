#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
modules=(../witness/Bare ../recursive-otherness/Terms ../identity/Identity ../origin/Origin ../witness/Family ../witness/Cells Fixed OneCell Third Decode Count)
export LEAN_PATH="$work"
lean --version
for src in "${modules[@]}"; do
  dir=$(cd "$(dirname "$src")" && pwd)
  name=$(basename "$src")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 -B "$here/verify.py" > "$work/verify.log"
diff -u "$here/verify.log" "$work/verify.log"
echo "Passed ${#modules[@]} Lean modules and both finite audits."
