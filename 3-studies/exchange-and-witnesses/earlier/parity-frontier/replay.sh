#!/usr/bin/env bash
# Python >=3.9, Lean 4.36.0 with Std. No Obelisk or Mathlib imports.
set -euo pipefail
cd "$(dirname "$0")"
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
for mod in Width Three; do
  log=$(printf '%s' "$mod" | tr '[:upper:]' '[:lower:]')-check.txt
  lean -DwarningAsError=true "$mod.lean" > "$temp/$log"
  diff -u "$log" "$temp/$log"
  if grep -Eq 'sorryAx|native_decide' "$temp/$log"; then exit 1; fi
  echo "$mod OK"
done
python3 -B checks.py > "$temp/results.json"
diff -q results.json "$temp/results.json"
echo 'Parity, rectangle and obstruction censuses OK'
