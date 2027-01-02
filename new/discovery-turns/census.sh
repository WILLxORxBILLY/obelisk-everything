set -euo pipefail
python3 -B prepare.py "$1" >"$OUT/in"
g++ -std=c++17 -O3 -march=native extend.cpp -o "$OUT/ext"
"$OUT/ext" <"$OUT/in" >"$OUT/completions" 2>"$OUT/search.log"
sed -i "s/ *$//" "$OUT/completions"
