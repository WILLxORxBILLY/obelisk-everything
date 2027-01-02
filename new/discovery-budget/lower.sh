set -euo pipefail
g++ -O3 -march=native -std=c++17 lower.cpp -lgmpxx -lgmp -o "$OUT/lower"
cd "$OUT";./lower "$1" <input >"floor$1" 2>"floor$1.log"
tail -8 "floor$1.log"
