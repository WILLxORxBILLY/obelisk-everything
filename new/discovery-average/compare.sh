set -euo pipefail
sed '/^int main/,$d' ../discovery-internal/test.cpp >"$OUT/instrument.h"
g++ -O3 -march=native -std=c++17 -I"$OUT" -I../discovery-internal compare.cpp -o "$OUT/compare"
p=$(realpath ../discovery-internal/evidence/packed.bin)
(cd "$OUT";./compare "$p" >compare.log;head -2 compare.log >sample.log;cat sample.log)
