#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
for t in packet:six.json bench:bench.json late:late.json trial:Taps.obl checks:checks.log; do
  python3 -I "${t%:*}.py" | diff -u "${t#*:}" -
done
python3 -I peers.py
"$LEAN36" -DwarningAsError=true Acquisition.lean | diff -u lean.log -
python3 -I plates.py
git diff --exit-code -- designPlot.svg timePlot.svg pricePlot.svg
(cd ../06 && sh formal.sh)
(cd .. && python3 -I audit.py && python3 -I replay.py Taps)
