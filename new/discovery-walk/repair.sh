set -euo pipefail
g++ -O3 -march=native -std=c++17 repair.cpp -o "$OUT/repair"
for n in 9 10 11;do
  "$OUT/repair" "$OUT/paths$n" <"$OUT/instance" >"$OUT/repair$n.log"
done
