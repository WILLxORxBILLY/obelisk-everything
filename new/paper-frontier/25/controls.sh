#!/usr/bin/env bash
set -euo pipefail
t="$1"
python3 controls.py "$t"
for x in perfect enhanced;do
 g++ -I. -std=c++17 -march=native -O3 "$t/${x}test.cpp" -o "$t/${x}test"
 "$t/${x}test" 0 4 4 positive
 "$t/${x}test" 0 4 4
done
