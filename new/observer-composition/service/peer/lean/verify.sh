#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")"
if grep -nE 'sorry|native_decide|implemented_by|^axiom ' *.lean; then exit 1; fi
d=$(mktemp -d)
trap 'rm -f "$d"/*; rmdir "$d"' EXIT
export LEAN_PATH="$d"
for mod in Geometry Counting Bank Field Machine Schedule Moments; do
    "${LEAN:-lean}" -DwarningAsError=true -o "$d/$mod.olean" "$mod.lean"
done > "$d/output"
diff -u axioms.txt "$d/output"
cat "$d/output"
