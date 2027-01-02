set -euo pipefail
python3 -B pack.py "$1" >"$OUT/pack.log"
g++ -std=c++17 -O3 -march=native bench.cpp -o "$OUT/bench"
(cd "$OUT"; ./bench >samples.csv 2>checksum)
