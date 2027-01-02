set -euo pipefail
g++ -O3 -std=c++17 -march=native attain.cpp -lgmpxx -lgmp -o "$OUT/attain"
"$OUT/attain" "$OUT/live.ids" "$OUT/prices" <"$OUT/input" >"$OUT/opt.txt" 2>"$OUT/attain.log"
tail "$OUT/attain.log"
awk 'NR>1 && $2==0{print;exit 1}' "$OUT/attain.log"
