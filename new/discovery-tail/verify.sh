#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?original Obelisk executable}" "${CORE:?finite core}"
export PYTHONPATH=.:../discovery-exact:../discovery-budget:../discovery-average:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
sha256sum --quiet -c SHA256SUMS
python3 -B bill.py |diff -u bill.json -
(cd ../discovery-exact;sha256sum --quiet -c SHA256SUMS)
bash prep.sh
if [[ ${PARALLEL:-0} == 1 ]];then
   bash run.sh tails & pid=$!
   bash run.sh kernel
   wait "$pid"
else
   bash run.sh tails
   bash run.sh kernel
fi
for name in count fold transport renewal;do python3 -B "$name.py"|tee "$OUT/$name.log";done
bash formal.sh
bash device.sh
diff -qr native "$OUT/native"
for f in tails.{log,out} kernel.{out,log,json} law.json count.log fold.log transport.log renewal.{log,json} Tail.{lean,log} device.{log,sha256};do
   cmp "evidence/$f" "$OUT/$f"
done
sha256sum --quiet -c SHA256SUMS
echo "PASS exact frequency, marked kernel, return bounds, native decoders, Lean, signed replay"
