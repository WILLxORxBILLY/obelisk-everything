#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
echo "Replay directory $tmp"
python3 -I run_native.py >"$tmp/native" 2>&1 &
native=$!
python3 -I compile4.py "$tmp" |diff -u compile.log - && python3 -I test_export.py "$tmp" |diff -u test.log - &
compiled=$!
python3 -I alternating.py "$tmp" |diff -u alternating.log - && python3 -I test_export.py "$tmp" --alternating |diff -u altcheck.log - &
alternate=$!
python3 -I formal.py |diff -q Sheet.lean -
lean -DwarningAsError=true Sheet.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Sheet.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I sheets.py |diff -u sheets.log -
python3 -I trace.py |diff -u trace.log -
python3 -I station.py |diff -u station.log -
(cd ../17;python3 -I upper.py |diff -q upper.json -)
(cd ../21;python3 -I coverage.py |diff -u coverage.log -; python3 -I finish.py |diff -u finish.log -)
python3 viewer.py "$tmp"
git diff --exit-code -- Lab.html Boundary.svg Jordan.svg Station.svg Waves.svg
(cd ..;python3 -I audit.py)
wait "$compiled"
wait "$alternate"
wait "$native"
tail -1 "$tmp/native"
echo 'Checkpoint 22 passed.'
