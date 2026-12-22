#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
lean --version
for file in ../recursive-otherness/Terms ../four-probes/Four ../presence/Presence ../presence/Example Blind Switch Cover Recovery; do
    name=$(basename "$file")
    folder=$(cd "$(dirname "$file")" && pwd)
    echo "Checking $name"
    lean -j2 -DwarningAsError=true --root="$folder" -o "$work/$name.olean" "$folder/$name.lean" | tee "$work/$name.log"
    if grep -q "sorryAx" "$work/$name.log"; then exit 1; fi
done
python3 -B verify.py > "$work/audit.log"
diff -u audit.log "$work/audit.log"
echo "Four Lean modules, four dependencies and exact finite audit passed."
