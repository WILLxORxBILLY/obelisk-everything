set -euo pipefail
g++ -std=c++17 -O3 -march=native horizon.cpp -o "$OUT/horizon"
"$OUT/horizon" <"$OUT/input" |tee "$OUT/horizon.log"
