#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$here"
lean --version
export LEAN_PATH="$work"
for file in ../four-probes/Four Twist; do
  folder=$(cd "$(dirname "$file")" && pwd)
  name=$(basename "$file")
  lean -j1 -DwarningAsError=true --root="$folder" -o "$work/$name.olean" "$folder/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 -B verify.py > "$work/verify.log"
diff -u verify.log "$work/verify.log"
echo "Both Lean modules and the finite rank certificate passed."
