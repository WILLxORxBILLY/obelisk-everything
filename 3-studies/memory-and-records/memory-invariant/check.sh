#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for src in lift graphs; do
  python3 -B -W error "$src.py" > "$tmp/$src.log"
  diff -u "$src.log" "$tmp/$src.log"
done
for src in Menus Bounds; do
  lean -DwarningAsError=true "$src.lean" > "$tmp/$src.log"
  if grep -q sorryAx "$tmp/$src.log"; then exit 1; fi
  cat "$tmp/$src.log"
done
echo "PASS. Both enumerations and both Lean modules replayed."
