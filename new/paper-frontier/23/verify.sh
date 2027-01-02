#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
echo "Replay directory $tmp"
python3 -I run_native.py >"$tmp/native" 2>&1 &
native=$!
python3 -I atlas.py |diff -u atlas.log - &
atlas=$!
python3 -I cutgen.py |diff -q Forced.lean -
lean -DwarningAsError=true Forced.lean |diff -u formal.log -
lean -DwarningAsError=true Pentagon.lean |diff -u pentagon.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Compass.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
for pair in audit23:audit recipe:recipe factor:factor reuse:reuse;do
 python3 -I "${pair%:*}.py"|diff -u "${pair#*:}.log" -
done
(cd ../17;python3 -I upper.py |diff -q upper.json -)
(cd ../22;python3 -I sheets.py|diff -u sheets.log -;python3 -I station.py|diff -u station.log -;python3 -I trace.py|diff -u trace.log -)
python3 viewer.py "$tmp"
git diff --exit-code -- Lab.html Fans.svg Links.svg Bridges.svg Recovery.svg Pentagon.svg
(cd ..;python3 -I audit.py)
wait "$atlas"
wait "$native"
tail -1 "$tmp/native"
echo 'Checkpoint 23 passed.'
