#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
g++ -O3 -std=c++17 -fPIC -shared ../20/angles.cpp -o "$tmp/r.so"
export ANGLE_LIB="$tmp/r.so"
sweep(){
  local log="$1"
  shift
  python3 -u sector.py "$@" |diff -u "$log".log -
  echo "$log passed"
}
sweep core 1 {0..13} &
p=$!
sweep s17 1 17 &
q=$!
sweep residual 1 15 16 18 19
sweep s14 1 14
sweep s20 1 20
sweep z14 0 14
sweep z20 0 20
wait "$q"
wait "$p"
