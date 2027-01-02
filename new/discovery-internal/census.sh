set -euo pipefail
g++ -O3 -std=c++17 -march=native census.cpp -o "$OUT/census"
"$OUT/census" <"$OUT/input" >"$OUT/frames" 2>"$OUT/census.log"
cat "$OUT/census.log"
