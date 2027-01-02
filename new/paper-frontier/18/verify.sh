#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
(cd ..;python3 -I replay.py Spin >"$tmp/replay" 2>&1 && tail -1 "$tmp/replay") &
native=$!
(cd ../17;python3 -I lower.py |diff -u lower.log -)
python3 -I packets.py |diff -u packets.log -
python3 -I cubes.py |diff -q cubes.json -
python3 -I verifycube.py
python3 -I frames.py |diff -u frames.log -
python3 -I angles.py
python3 -I product.py |diff -u product.log -
python3 -I formal.py |diff -q Frame.lean -
lean -DwarningAsError=true Frame.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Spin.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I viewer.py "$tmp"
git diff --exit-code -- data.json Lab.html Frames.svg Rotation.svg Cubes.svg Product.svg
(cd ..;python3 -I audit.py)
wait "$native"
echo "18 passed. Logs and plate previews in $tmp"
