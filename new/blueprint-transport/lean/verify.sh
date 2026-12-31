#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
leaner="${LEAN:-lean}"
"$leaner" --version | grep -Fq 'version 4.36.0'
scratch=$(mktemp -d)
trap 'rm -f "$scratch"/*.olean "$scratch"/receipt.txt && rmdir "$scratch"' EXIT
export LEAN_PATH="$scratch"
for unit in Turns Charts Words Converse Parallel Reuse Frames Extract Axis; do
  "$leaner" -DwarningAsError=true -o "$scratch/$unit.olean" "$unit.lean"
done | tee "$scratch/receipt.txt"
if grep -q sorryAx "$scratch/receipt.txt"; then exit 1; fi
diff -u axioms.txt "$scratch/receipt.txt"
