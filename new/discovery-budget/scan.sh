set -euo pipefail
g++ -std=c++17 -O3 -march=native scan.cpp -o "$OUT/scan"
cd "$OUT"
for d in 5 6 7; do
    ./scan possible.ids "$d" <input >"keep$d" 2>"scan$d.log"
    cat "scan$d.log"
    wc -l "keep$d"
done
