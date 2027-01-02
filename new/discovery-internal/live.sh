set -euo pipefail
g++ -O3 -march=native -std=c++17 live.cpp -o "$OUT/live"
"$OUT/live" "$OUT/frames" <"$OUT/input" >"$OUT/live.ids" 2>"$OUT/live.log"
cat "$OUT/live.log"
