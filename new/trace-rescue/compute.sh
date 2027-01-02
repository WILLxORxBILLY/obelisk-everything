#!/usr/bin/env bash
set -euo pipefail
dir=$(mktemp -d)
for n in 6 7; do
 for f in kernel game; do
   g++ -std=c++17 -O3 -march=native -DDEPTH=$n "$f.cpp" -o "$dir/$f"
 done
 "$dir/kernel" > "$dir/rows"
 "$dir/game" < "$dir/rows"
done
