#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?export OBL as the absolute path of the built Rust language binary}"
export PYTHONPATH=.:../force-discovery PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
OUT="$d/ports" python3 -B ../discovery-recursion/replay_port.py
cmp ../discovery-recursion/state/port.json "$d/ports/port.json"
src="$d/ports/LocalGeometry0.obl"
export OUT="$d"
python3 -B roots.py "$src" | diff -u roots.log -
cmp routes.json "$d/routes.json"
python3 -B pencil.py "$src" | diff -u pencil.log -
python3 -B ../discovery-recursion/obstruction.py "$src" |diff -u center.log -
python3 -B exclude.py "$src" |diff -u exclude.log -
cmp pairs.bin "$d/pairs.bin"
python3 -B audit.py "$src" |diff -u audit.log -
cmp seeds.json "$d/seeds.json"
python3 -B reduce.py "$src"
cmp preliminary.json "$d/core.json"
python3 -B blocks.py "$src"
cmp blocks.json "$d/blocks.json"
python3 -B kernel.py "$src"
python3 -B emit.py "$src"
for f in Fibre Terminal;do
    cmp "$f.lean" "$d/$f.lean"
    lean "$d/$f.lean" | diff -u "$f.log" -
done
export OUT="$d/native"
mkdir "$OUT"
python3 -B native.py "$src"
g++ -std=c++17 -O3 find.cpp -o "$d/find"
python3 -B find.py "$src" "$d/find" |diff -u find.log -
diff -qr native "$d/native"
OUT="$d" python3 -B plate.py "$src"
for f in plate.svg plate.png stats.json;do cmp "$f" "$d/$f";done
sha256sum --quiet -c SHA256SUMS
echo "All checks passed"
