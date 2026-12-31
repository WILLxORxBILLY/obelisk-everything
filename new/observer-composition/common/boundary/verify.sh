#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
g++ -std=c++20 -O3 -Wall -Werror gram.cpp -o "$d/gram"
"$d/gram" >"$d/records"
python3 -B audit.py "$d/records"
lean -j2 -DwarningAsError=true Boundary.lean | tee "$d/deps"
test "$(grep -c "^'CommonBoundary\\." "$d/deps")" -eq 9
if grep -Eq 'sorryAx|_native|implemented_by' "$d/deps";then exit 1;fi
