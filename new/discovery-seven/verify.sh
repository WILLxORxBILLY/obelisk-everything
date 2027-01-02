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
(cd ../discovery-exact && sha256sum --quiet -c SHA256SUMS)
bash prep.sh
if [[ ${DISCOVER:-1} == 1 ]];then
    bash explore.sh
    for i in i1 i2; do
        cmp "$OUT/$i.log" "evidence/$i.log"
        cmp "$OUT/$i.choices" "evidence/$i.choices"
    done
    cmp first/final.cost "$OUT/i1.cost"
    LC_ALL=C sort -n "$OUT/i1.txt" |cmp first/plan.txt -
else
    cp evidence/final.cost "$OUT/seed"
    cp first/plan.txt "$OUT/draft.txt"
fi
bash proof.sh
diff -qr native "$OUT/native"
for f in probes native.log final.cost proof.log final.choices plan.txt;do cmp "$OUT/$f" "evidence/$f";done
bash formal.sh "$src" & leanpid=$!
bash audit.sh
wait "$leanpid"
python3 -B penalty.py |tee "$OUT/penalty.log"
python3 -B prices.py |tee "$OUT/prices.log"
python3 -B selector.py
diff -qr selector "$OUT/selector"
bash deploy.sh "$src" & packpid=$!
bash middle.sh & midpid=$!
bash toll.sh
wait "$packpid"
wait "$midpid"
for f in middle/*;do cmp "$f" "$OUT/$f";done
for f in Budget.lean Budget.log Transport.obl Transport.receipt.json signed.log verified.json study.log study.json pack.log packed.bin sample.log physical.log images.sha256 penalty.json penalty.log prices.log price1 price2 toll1.log toll1.out toll2.log toll2.out frontier.json;do cmp "$OUT/$f" "evidence/$f";done
(cd "$OUT" && sha256sum -c images.sha256)
sha256sum --quiet -c SHA256SUMS
echo "PASS seven-turn optimum, both supporting prices, three regimes, original repairs, signed checks, Lean and packed replay"
