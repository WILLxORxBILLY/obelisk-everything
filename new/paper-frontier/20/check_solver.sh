#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
g++ -O3 -std=c++17 -fPIC -shared angles.cpp -o "$tmp/angles.so"
python3 geometry.py
ANGLE_LIB="$tmp/angles.so" python3 -u solver.py |tee "$tmp/result" |diff -u solver.log -
echo "82 cases closed, log in $tmp/result"
