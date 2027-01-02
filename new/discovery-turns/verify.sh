#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?export OBL with absolute path to obelisk-lang}"
export PYTHONPATH=.:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
OUT="$d/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$d/ports/port.json" ../discovery-recursion/state/port.json
src="$d/ports/LocalGeometry0.obl"
export OUT="$d"
python3 -B ../discovery-37/roots.py "$src" | diff -u ../discovery-37/roots.log -
cmp "$d/routes.json" ../discovery-37/routes.json
python3 -B local.py "$src" | diff -u local.log -
python3 -B flags.py "$src" | diff -u flags.log -
bash census.sh "$src"
cmp "$d/search.log" search.log
cmp "$d/completions" completions.txt
bash other.sh "$src"
cmp "$d/second.log" second.log
bash orbit.sh
cmp "$d/orbit.log" orbit.log
python3 -B count.py "$src" |diff -u count.log -
mkdir "$d/data"
export DATA="$d/data"
OUT="$DATA" python3 -B factors.py | diff -u factors.log -
diff -qr data "$DATA"
python3 -B cross.py "$src"
python3 -B kernel.py
cmp "$d/Cost.lean" Cost.lean
lean "$d/Cost.lean"|diff -u Cost.log -
OUT="$d/native" python3 -B verify_panel.py "$src"
OUT="$d/native" python3 -B controls.py "$src"
diff -qr native "$d/native"
python3 -B plot.py
for f in plate.png plate.svg;do cmp "$d/$f" "$f";done
sha256sum --quiet -c SHA256SUMS
echo "All checks passed"
