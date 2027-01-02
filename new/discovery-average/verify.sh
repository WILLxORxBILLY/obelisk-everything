#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?original engine required}" "${CORE:?original finite Core required}"
export PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=.:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery
export OUT=$(mktemp -d)
echo "$OUT"
sha256sum --quiet -c SHA256SUMS
python3 -B bill.py | diff -u bill.json -
src="$OUT/ports/LocalGeometry0.obl"
bash prepare.sh
bash price.sh
bash horizon.sh >"$OUT/independent.log" & direct=$!
bash attain.sh
bash rigid.sh
python3 -B audit.py "$src" >"$OUT/audit.log"
bash batch.sh >"$OUT/shared.log" & shared=$!
bash greedy.sh
bash check_greedy.sh "$src"
python3 -B invariant.py
python3 -B native.py "$src" >"$OUT/native.log"
diff -qr native "$OUT/native"
bash formal.sh "$src"
bash deploy.sh "$src"
bash compare.sh
python3 -B countdown.py "$src" >"$OUT/countdown.log"
(cd "$OUT" && sha256sum -c images.sha256)
wait "$shared"
wait "$direct"
python3 -B suffix.py "$src" >"$OUT/suffix.log"
for f in evidence/*;do cmp "$f" "$OUT/${f#evidence/}";done
sha256sum --quiet -c SHA256SUMS
cat "$OUT/suffix.log"
echo "Verified prices, paid attainment, rigidity, myopia, Lean, native decisions and all horizon certificates"
