#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
d=$(mktemp -d)
python3 -B shape.py
g++ -std=c++17 -O3 -Wall -Wextra -Werror scan.cpp -o "$d/scan"
"$d/scan"
python3 -B lift.py
lean -DwarningAsError=true Counting.lean | tee "$d/lean"
if grep -Eq 'sorryAx|_native' "$d/lean"; then exit 1; fi
