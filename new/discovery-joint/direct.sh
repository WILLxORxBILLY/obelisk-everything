set -euo pipefail
python3 -B ../discovery-expend/raw.py "$1" >"$OUT/physical"
g++ -O3 -std=c++17 -march=native direct.cpp -o "$OUT/direct"
"$OUT/direct" <"$OUT/physical" |tee "$OUT/direct.log"
