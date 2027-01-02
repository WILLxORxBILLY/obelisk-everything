set -eu
g++ -O3 -march=native -std=c++17 orbit.cpp -o "$OUT/orbit"
python3 -B input.py > "$OUT/group"
"$OUT/orbit" < "$OUT/group" > "$OUT/orbit.log"
