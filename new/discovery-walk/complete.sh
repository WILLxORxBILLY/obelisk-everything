set -euo pipefail
g++ -std=c++17 -O3 -march=native -fopenmp complete.cpp -o "$OUT/exact"
export OMP_NUM_THREADS=4
: >"$OUT/counts"
for i in 8 9 10 11 12;do
    "$OUT/exact" "$i" <"$OUT/instance" >"$OUT/paths$i" 2>>"$OUT/counts"
done
