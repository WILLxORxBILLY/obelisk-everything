set -eu
g++ -std=c++20 -march=native -O3 -DCERT policy.cpp -lgmpxx -lgmp -o "$OUT/proof"
cd "$OUT"
./proof seed final probes <input >raw 2>proof.log
LC_ALL=C sort -n raw >plan.txt
cmp seed final.cost
tail proof.log
