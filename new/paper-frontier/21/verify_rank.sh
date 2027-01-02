#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
g++ -O3 -std=c++17 rank.cpp -o "$tmp/rank"
python3 -u torsion.py 0 |diff -u left.log - &
p=$!
python3 -u torsion.py 1 |diff -u right.log -
wait "$p"
python3 -I matrix.py |"$tmp/rank" |diff -u ranks.log -
awk 'NF!=2 || $2<55 || $2>60 {exit 1} END {if(NR!=4009) exit 1}' ranks.log
echo "All 21 cases passed, including 4009 exact rank comparisons."
