set -euo pipefail
d=$1
g++ -O3 -march=native -std=c++17 exchange.cpp -lgmpxx -lgmp -o "$OUT/calc$d"
cd "$OUT"
./calc$d keep$d "$d" "cost$d" <input >"plan$d.txt" 2>"run$d.log"
tail -8 "run$d.log"
