#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?absolute path to original obelisk-lang}" "${CORE:?absolute path to finite core}"
export PYTHONPATH=.:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
sha256sum --quiet -c SHA256SUMS
python3 -B bill.py | diff -u bill.json -
OUT="$OUT/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$OUT/ports/port.json" ../discovery-recursion/state/port.json
src="$OUT/ports/LocalGeometry0.obl"
python3 -B ../discovery-37/roots.py "$src" |diff -u ../discovery-37/roots.log -
cmp "$OUT/routes.json" ../discovery-37/routes.json
python3 -B ../discovery-feedback/input.py "$src" >"$OUT/input"
python3 -B rewrite.py "$src" >"$OUT/rewrite.log"
bash census.sh
bash live.sh
bash stream.sh full
bash stream.sh small prune
python3 -B check.py "$src" >"$OUT/check.log"
bash formal.sh "$src"
python3 -B pack.py "$src" >"$OUT/pack.log"
bash test.sh
python3 -B mean.py
OUT="$OUT/unmarked" python3 -B unmarked.py "$src" >"$OUT/unmarked.log"
diff -qr unmarked "$OUT/unmarked"
for f in evidence/*;do cmp "$f" "$OUT/${f#evidence/}";done
(cd "$OUT" && sha256sum -c images.sha256)
bash native.sh "$src"
diff -qr native "$OUT/native"
sha256sum --quiet -c SHA256SUMS
echo "Perpetual acquisition, Lean certificate, physical transfer and native clocks reproduced"
