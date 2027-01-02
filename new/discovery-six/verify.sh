#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?original language executable}" "${CORE:?original finite core}"
export PYTHONPATH=.:../discovery-exact:../discovery-budget:../discovery-average:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
src="$OUT/ports/LocalGeometry0.obl"
sha256sum --quiet -c SHA256SUMS
python3 -B bill.py |diff -u bill.json -
(cd ../discovery-seven && sha256sum --quiet -c SHA256SUMS)
python3 -B locate.py |cmp evidence/trace -
bash prep.sh
bash prune.sh
for f in six.ids prune.log;do cmp evidence/"$f" "$OUT/$f";done
python3 -B blind.py |cmp evidence/cores.log -
bash explore.sh
for i in i1 i2 i3; do
    cmp "$OUT/$i.log" "evidence/$i.log"
    cmp "$OUT/$i.choices" "evidence/$i.choices"
done
cmp first/final.cost "$OUT/i1.cost"
LC_ALL=C sort -n "$OUT/i1.txt" |cmp first/plan.txt -
bash proof.sh
diff -qr native "$OUT/native"
for f in probes native.log final.cost proof.log final.choices plan.txt;do cmp "$OUT/$f" "evidence/$f";done
bash formal.sh "$src" & leanpid=$!
bash audit.sh
wait "$leanpid"
python3 -B penalty.py |tee "$OUT/penalty.log"
bash deploy.sh "$src"
for f in Budget.lean Budget.log Transport.obl Transport.receipt.json signed.log verified.json study.log study.json pack.log packed.bin sample.log physical.log images.sha256 penalty.json penalty.log;do cmp "$OUT/$f" "evidence/$f";done
(cd "$OUT" && sha256sum -c images.sha256)
sha256sum --quiet -c SHA256SUMS
echo "PASS six-turn discovery, boundary, native repairs, mean and joint minima, Lean, signed and packed replay"
