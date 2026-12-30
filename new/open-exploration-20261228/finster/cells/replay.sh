set -eu
K="${1:?path to eleven/kernel_all.json}"
d=$(mktemp -d)
python3 -B contact.py "$K" "$d"
python3 -B slope.py "$K"
python3 -B strip.py "$K"
g++ -std=c++17 -O3 -fno-fast-math -frounding-math -ffp-contract=off -fno-math-errno faces.cpp -o "$d/faces"
for f in same opp other; do
    printf '%s ' "$f"
    "$d/faces" <"$d/$f.dat"
done
