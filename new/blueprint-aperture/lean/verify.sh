#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
leaner="${LEAN:-lean}"
"$leaner" --version | grep -Fq 'version 4.36.0'
python3 -B certify.py
work=$(mktemp -d)
trap 'rm -f "$work"/*.olean "$work"/proof.txt && rmdir "$work"' EXIT
export LEAN_PATH="$work"
for module in Cube Read Service Boundary Closure Minimal; do
  "$leaner" -DwarningAsError=true -o "$work/$module.olean" "$module.lean"
done | tee "$work/proof.txt"
diff -u axioms.txt "$work/proof.txt"
