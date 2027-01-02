#!/usr/bin/env bash
set -euo pipefail
here=$PWD
: "${M:?set M to scratch directory}"
python3 -Bu five.py
g++ -std=c++17 -O3 reduce.cpp -o "$M/reduce"
sed -e s/1000000007/1000000009/ -e 's/"kernel"/"alt"/' reduce.cpp >"$M/alt.cpp"
g++ -std=c++17 -O3 "$M/alt.cpp" -o "$M/alt"
for mode in 1 0;do
  (cd "$M"; ./reduce n5 235273 "$mode") 2>"$M/rank$mode"
  (cd "$M"; ./alt n5 235273 "$mode") 2>"$M/ortho$mode"
  cmp "$M/rank$mode" "$M/ortho$mode"
  cat "$M/rank$mode"
done
grep -q '5 rank 225617 left 9656 ' "$M/rank1"
grep -q '5 rank 218061 left 17212 ' "$M/rank0"
python3 -Bu kernel.py 1 0
python3 -Bu front.py
python3 -Bu anchor.py
