set -euo pipefail
g++ -O3 -march=native -std=c++17 adverse.cpp -o "$OUT/adverse"
cd "$OUT"
./adverse frames <input >possible.ids 2>adverse.log
cat adverse.log
