set -euo pipefail
python3 -B raw.py "$1" >"$OUT/physical"
g++ -std=c++17 -O3 -march=native raw.cpp -o "$OUT/raw"
"$OUT/raw" <"$OUT/physical" |tee "$OUT/raw.log"
