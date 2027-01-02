#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?absolute path to original obelisk-lang}" "${CORE:?absolute path to verified finite core}"
export PYTHONPATH=.:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
OUT="$d/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$d/ports/port.json" ../discovery-recursion/state/port.json
src="$d/ports/LocalGeometry0.obl"
export OUT="$d"
python3 -B ../discovery-37/roots.py "$src" |diff -u ../discovery-37/roots.log -
cmp "$d/routes.json" ../discovery-37/routes.json
bash freecheck.sh "$src" |diff -u evidence/free.log -
python3 -B discover_tree.py "$src"|diff -u evidence/discover.log -
cmp "$d/first.json" evidence/first.json
python3 -B direct.py "$src" |diff -u evidence/direct.log -
bash motion.sh "$src"
for f in min.log best.json;do cmp "$d/$f" "evidence/$f";done
for f in first best;do python3 -B replay.py "$src" "$d/$f.json"|diff -u "evidence/$f.log" -;done
echo "Both optima and policies reproduced"
mkdir -p "$d/native"
OUT="$d/native" python3 -B compile_policy.py "$src" |diff -u evidence/core.log -
OUT="$d/native" python3 -B check.py "$src" |diff -u evidence/check.log -
diff -qr native "$d/native"
echo "Core and native synthesis and controls reproduced"
bash bench.sh "$src"
for f in pack.log checksum fixed.bin feedback.bin;do cmp "$d/$f" "evidence/$f";done
bash lean.sh "$src"
for f in Game.lean Game.log subset.json subset.log;do cmp "$d/$f" "evidence/$f";done
sha256sum --quiet -c SHA256SUMS
echo "Lean obstruction and packed replay verified"
