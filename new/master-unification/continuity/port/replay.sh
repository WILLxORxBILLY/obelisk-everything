#!/usr/bin/env bash
set -euo pipefail
exe=$(realpath "$1")
cd "$(dirname "$0")"
work=$(mktemp -d)
python3 -B check.py "$exe" "$work" | diff replay.log -
diff -r data "$work"
lean -DwarningAsError=true Sign.lean | diff lean.log -
echo 'PASS original signed axes, leakage, dual polynomials, tag controls, native inversions and Lean'
