#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
lean --version
export LEAN_PATH="$work"
for source in ../recursive-otherness/Terms ../four-probes/Four Dependence Occurrence Trace Composition Join Witness Code; do
  name=$(basename "$source")
  folder=$(cd "$(dirname "$source")" && pwd)
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$folder" -o "$work/$name.olean" "$folder/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 -B verify.py > "$work/verify.log"
diff -u verify.log "$work/verify.log"
echo "Passed seven modules, two dependencies and the finite audit."
