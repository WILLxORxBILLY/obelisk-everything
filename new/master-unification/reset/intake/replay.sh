#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 -B check.py |diff check.log -
python3 -B characters.py "$x" "$d" |diff characters.log -
for z in 15 63; do cmp "Hidden$z.obl" "$d/Hidden$z.obl"; done
echo 'PASS Master VIII intake, active heads, signed paired words, hidden character controls and timing leakage'
