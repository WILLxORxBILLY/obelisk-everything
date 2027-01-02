#!/usr/bin/env bash
set -euo pipefail
t=$(mktemp -d)
trap 'rm -f "$t/kernel" "$t/solver" "$t/data"; rmdir "$t"' EXIT
for m in 7 8; do
  for prog in kernel solver; do
    g++ -std=c++20 -O3 -march=native -DDEPTH="$m" "$prog.cpp" -o "$t/$prog"
  done
  "$t/kernel" > "$t/data"
  "$t/solver" < "$t/data"
done
