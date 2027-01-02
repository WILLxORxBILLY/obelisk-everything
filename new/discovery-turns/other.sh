set -euo pipefail
python3 -B other.py "$1" > "$OUT/other"
g++ -std=c++17 -O3 -march=native other.cpp -o "$OUT/second"
"$OUT/second" "$OUT/in" < "$OUT/other" > "$OUT/other.txt" 2>"$OUT/second.log"
diff -u <(cut -d' ' -f1,5- completions.txt |LC_ALL=C sort) <(LC_ALL=C sort "$OUT/other.txt")
tail -1 "$OUT/second.log"
