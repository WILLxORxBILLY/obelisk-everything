set -euo pipefail
g++ -std=c++17 -O3 -march=native synth.cpp -o "$OUT/synth"
d=$(tail -1 "$OUT/tails.log"|awk '{print $1-1}')
"$OUT/synth" "$d" <"$OUT/input" >"$OUT/trees.jsonl" 2>"$OUT/synth.log"
cat "$OUT/synth.log"
