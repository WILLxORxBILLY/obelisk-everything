set -euo pipefail
python3 -B input.py "$1" >"$OUT/input"
g++ -std=c++17 -O3 -march=native motion.cpp -o "$OUT/motion"
"$OUT/motion" <"$OUT/input" >"$OUT/best.json" 2>"$OUT/min.log"
