set -euo pipefail
g++ -std=c++17 -O3 -march=native free.cpp -o "$OUT/free"
"$OUT/free" 6 <"$OUT/input" >"$OUT/free.json" 2>"$OUT/free.log"
cat "$OUT/free.log"
