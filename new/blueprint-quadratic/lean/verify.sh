#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
leaner="${LEAN:-lean}"
"$leaner" --version | grep -Fq 'version 4.36.0'
work=$(mktemp -d)
trap 'rm -f "$work"/*.olean "$work"/proof.txt && rmdir "$work"' EXIT
export LEAN_PATH="$work"
for module in Quotient Pivots Readout Native Noise Walk Paired; do
  "$leaner" -DwarningAsError=true -o "$work/$module.olean" "$module.lean"
done | tee "$work/proof.txt"
if grep -q 'sorryAx' "$work/proof.txt"; then exit 1; fi
diff -u axioms.txt "$work/proof.txt"
