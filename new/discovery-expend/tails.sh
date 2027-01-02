set -euo pipefail
g++ -std=c++17 -O3 -march=native tails.cpp -o "$OUT/tails"
"$OUT/tails" <"$OUT/physical" >"$OUT/tails.log"
wc -l "$OUT/tails.log"
