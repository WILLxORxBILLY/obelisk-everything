set -euo pipefail
g++ -std=c++17 -O3 -march=native horizon.cpp -lgmpxx -lgmp -o "$OUT/horizon"
cd "$OUT";./horizon live.ids prices <input >horizons 2>horizon.log
cat horizon.log
