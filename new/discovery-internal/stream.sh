set -euo pipefail
g++ -O3 -std=c++17 -march=native stream.cpp -o "$OUT/stream"
"$OUT/stream" "$OUT/live.ids" "${@:2}" <"$OUT/input" >"$OUT/$1.txt" 2>"$OUT/$1.log"
tail "$OUT/$1.log"
