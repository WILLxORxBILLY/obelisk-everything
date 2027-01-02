#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 -B check.py |diff check.log -
python3 -B leak.py "$x" "$d" |diff leak.log -
lean -DwarningAsError=true Leak.lean |diff lean.log -
echo 'PASS Master VII intake, peer pins, parity leakage, native collisions and Lean'
