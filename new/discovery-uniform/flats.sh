set -euo pipefail
d=$(mktemp -d)
python3 -B flats.py >"$d/h"
g++ -std=c++17 -O3 -march=native flats.cpp -o "$d/flats"
"$d/flats" >"$d/k"
diff -u "$d/h" "$d/k"
cat "$d/h"
