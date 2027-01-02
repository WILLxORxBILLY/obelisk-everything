set -euo pipefail
python3 -B signed_table.py "$1" > "$OUT/signs"
g++ -std=c++17 -march=native -O3 -fopenmp signed.cpp -o "$OUT/signed"
"$OUT/signed" "$OUT/signs" < "$OUT/instance" > "$OUT/loops" 2>"$OUT/signed.log"
for i in 12 14 16;do
    awk -v n="$i" 'length==n' "$OUT/loops" > "$OUT/loop$i"
    "$OUT/repair" "$OUT/loop$i" < "$OUT/instance" > "$OUT/slot$i.log"
    grep '^paths ' "$OUT/slot$i.log"
done
