#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?original language executable}" "${CORE:?finite core executable}"
export PYTHONPATH=.:../discovery-average:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
sha256sum --quiet -c SHA256SUMS
python3 -B bill.py |diff -u bill.json -
src="$OUT/ports/LocalGeometry0.obl"
bash ../discovery-average/prepare.sh
bash adverse.sh
bash lower.sh 5 & lower=$!
bash scan.sh
cmp "$OUT/keep5" "$OUT/live.ids"
bash exchange.sh 6
bash ablation.sh "$src" & control=$!
bash audit.sh "$src" 6
python3 -B study.py >"$OUT/study.log"
bash deploy.sh "$src" & deploy=$!
python3 -B sixth.py "$src" >"$OUT/sixth.log"
diff -qr native "$OUT/native"
wait "$lower"
bash formal.sh "$src"
wait "$deploy"
wait "$control"
for f in fixed/*;do cmp "$f" "$OUT/$f";done
python3 -B traces.py "$src"
cmp traces.html "$OUT/traces.html"
node test_traces.js "$OUT/traces.html"
(cd "$OUT" && sha256sum -c images.sha256)
for f in evidence/*;do cmp "$f" "$OUT/${f#evidence/}";done
sha256sum --quiet -c SHA256SUMS
cat "$OUT/study.log" "$OUT/sixth.log"
echo "Joint-budget policy, lower bound, signed deployment, native and Lean checks reproduced"
