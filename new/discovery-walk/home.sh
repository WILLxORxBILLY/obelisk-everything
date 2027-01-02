set -euo pipefail
export OMP_NUM_THREADS=4
g++ -std=c++17 -march=native -O3 -fopenmp home.cpp -o "$OUT/home"
: >"$OUT/home.log"
for n in 10 11 12 13 14 15 16;do
 "$OUT/home" "$n" < "$OUT/instance" > "$OUT/tour$n" 2>>"$OUT/home.log"
done
