#!/usr/bin/env bash
set -euo pipefail
unset PYTHONOPTIMIZE
cd "$(dirname "$0")"
td=$(mktemp -d)
for f in Split.lean Price.lean; do
   lean -j2 -DwarningAsError=true "$f"
done
python3 -B policy.py
g++ -O3 -std=c++20 lower.cpp -o "$td/check"
"$td/check"
python3 -B audit.py
python3 -B eleven.py
python3 -B parity.py
