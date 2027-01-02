#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?absolute path to obelisk-lang required}"
export PYTHONPATH=.:../discovery-turns:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
OUT="$d/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$d/ports/port.json" ../discovery-recursion/state/port.json
src="$d/ports/LocalGeometry0.obl"
export OUT="$d"
python3 -B ../discovery-37/roots.py "$src" |diff -u ../discovery-37/roots.log -
cmp "$d/routes.json" ../discovery-37/routes.json
python3 -B generate.py "$src" | diff -u ../discovery-turns/factors.log -
for f in profiles minima hist;do cmp "$d/$f.json" "../discovery-turns/data/$f.json";done
lean Walk.lean |diff -u Walk.log -
bash complete.sh
for f in counts paths12;do cmp "$d/$f" "evidence/$f";done
(cd "$d";sha256sum --quiet -c -) <evidence/inputs.sha256
bash independent.sh "$src"
cmp "$d/second" evidence/second
bash repair.sh
bash home.sh
(cd "$d";sha256sum --quiet -c -) <evidence/home.sha256
bash closed_repair.sh
bash signed.sh "$src"
(cd "$d";sha256sum --quiet -c -) <evidence/loops.sha256
bash slot18.sh
for f in evidence/{repair*,return*,slot*,home.log,signed.log,tour*};do cmp "$d/${f#evidence/}" "$f";done
OUT="$d/deployment" python3 -B deploy.py "$src" |diff -u deployment.log -
diff -qr deployment "$d/deployment"
sha256sum --quiet -c SHA256SUMS
echo "All proofs and schedules reproduced"
