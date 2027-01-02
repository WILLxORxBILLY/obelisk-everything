set -euo pipefail
g++ -std=c++17 -O3 -march=native path.cpp -o "$OUT/path"
"$OUT/path" <"$OUT/input" >"$OUT/endpoints" 2>"$OUT/path.log"
cat "$OUT/path.log"
wc -l "$OUT/endpoints"
