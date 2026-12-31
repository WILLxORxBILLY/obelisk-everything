#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
lean -j2 -DwarningAsError=true Pivot.lean
td=$(mktemp -d)
g++ -std=c++20 -O3 -march=native fixed.cpp -o "$td/fixed"
"$td/fixed" | tee "$td/replay"
cmp "$td/replay" fixed.txt
python3 -B check.py
python3 -B bridge.py
