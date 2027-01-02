set -euo pipefail
export OMP_NUM_THREADS=4
python3 -B independent.py "$1" > "$OUT/polar"
g++ -std=c++17 -fopenmp -march=native -O3 independent.cpp -o "$OUT/ind"
: > "$OUT/second"
for n in 8 9 10 11; do
 "$OUT/ind" "$n" < "$OUT/polar" > "$OUT/ind$n" 2>> "$OUT/second"
 cmp "$OUT/ind$n" "$OUT/paths$n"
done
cat "$OUT/second"
