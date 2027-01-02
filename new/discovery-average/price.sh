set -euo pipefail
g++ -O3 -march=native -std=c++17 price.cpp -lgmpxx -lgmp -o "$OUT/price"
"$OUT/price" "$OUT/live.ids" <"$OUT/input" >"$OUT/prices" 2>"$OUT/price.log"
cat "$OUT/price.log"
