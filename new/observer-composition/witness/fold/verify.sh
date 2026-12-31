#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
trace="$(mktemp)"
lean -j2 -DwarningAsError=true Fold.lean | tee "$trace"
test "$(grep -c '^.SixBins\.' "$trace")" -eq 17
if grep -Eq 'sorryAx|_native' "$trace"; then exit 1; fi
python3 -B check.py
