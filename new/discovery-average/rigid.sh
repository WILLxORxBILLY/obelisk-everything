set -euo pipefail
g++ -std=c++17 -O3 -march=native rigid.cpp -lgmpxx -lgmp -o "$OUT/rigid"
"$OUT/rigid" "$OUT/live.ids" "$OUT/prices" <"$OUT/input" >"$OUT/flow" 2>"$OUT/rigid.log"
cat "$OUT/rigid.log"
