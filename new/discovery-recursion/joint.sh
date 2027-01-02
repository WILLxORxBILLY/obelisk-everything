set -euo pipefail
d=$(mktemp -d)
g++ -std=c++17 -O3 -march=native retained.cpp -o "$d/R"
g++ -std=c++17 -O3 -march=native attempt.cpp -o "$d/pick"
"$d/R" >"$d/R.txt"
python3 -B features.py | tail -231 > "$d/feats"
"$d/pick" "$d/R.txt" 4349952 <"$d/feats" >"$OUT/panel.txt"
cat "$OUT/panel.txt"
python3 -B joint.py "$OUT/panel.txt"
