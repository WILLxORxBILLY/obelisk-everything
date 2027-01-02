set -euo pipefail
g++ -O3 -std=c++17 -march=native test.cpp -o "$OUT/test"
cd "$OUT"
sha256sum run.bin packed.bin fixture.bin bank.bin >images.sha256
./test >physical.log
cat physical.log
./test bench >timing.log
tail -6 timing.log
