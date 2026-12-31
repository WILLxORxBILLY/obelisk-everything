#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
out=$(mktemp)
lean -j2 -DwarningAsError=true Selector.lean | tee "$out"
test "$(grep -c "^'Selector\\." "$out")" = 9
if grep -Eq 'sorryAx|implemented_by|_native' Selector.lean "$out"; then exit 1; fi
python3 -B checks.py
