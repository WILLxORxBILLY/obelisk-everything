#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?original language executable}" "${CORE:?original finite core}"
export PYTHONPATH=.:../discovery-budget:../discovery-average:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
src="$OUT/ports/LocalGeometry0.obl"
sha256sum --quiet -c SHA256SUMS
python3 -B bill.py |diff -u bill.json -
bash ../discovery-average/prepare.sh
(cd ../discovery-budget && bash adverse.sh)
if [[ ${DISCOVER:-0} == 1 ]];then
    bash go.sh quick
    cmp "$OUT/quick.out" evidence/quick.out
    bash iterate.sh
    for i in {1..4};do cmp "$OUT/i$i.log" "evidence/i$i.log";done
else
    cp evidence/final.cost "$OUT/seed"
    cp evidence/plan.txt "$OUT/i4.txt"
fi
python3 -B repair.py "$src"
diff -qr native "$OUT/native"
cmp evidence/probes "$OUT/probes"
bash certify.sh
for f in final.cost proof.log final.choices plan.txt;do cmp "$OUT/$f" "evidence/$f";done
bash formal.sh "$src" & leanpid=$!
bash audit.sh
python3 -B study.py >"$OUT/study.log"
wait "$leanpid"
bash deploy.sh "$src"
for f in Budget.lean Budget.log Transport.obl Transport.receipt.json signed.log verified.json study.log study.json pack.log packed.bin sample.log physical.log images.sha256;do cmp "$OUT/$f" "evidence/$f";done
(cd "$OUT" && sha256sum -c images.sha256)
sha256sum --quiet -c SHA256SUMS
cat "$OUT/study.log"
echo "PASS exact minimum, controller, signed physical replay, native repairs and Lean checks"
