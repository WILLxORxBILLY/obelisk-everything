#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
echo "Replay directory $tmp"
python3 -I run_native.py >"$tmp/native" 2>&1 &
native=$!
python3 -I formal.py|diff -q Fold.lean -
lean -DwarningAsError=true Fold.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py|diff -q Relay.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
for name in anchor duality density five counter;do
 python3 -I "$name.py"|diff -u "$name.log" -
done
python3 -I fold.py|diff -q fold.json -
(cd ../17;python3 -I upper.py |diff -q upper.json -)
(cd ../22;python3 -I sheets.py|diff -u sheets.log -)
(cd ../23;python3 -I audit23.py|diff -u audit.log -)
python3 viewer.py "$tmp"
git diff --exit-code -- Lab.html Cover.svg Gluing.svg Twist.svg Returns.svg
(cd ..;python3 -I audit.py)
wait "$native"
tail -1 "$tmp/native"
echo 'Proof and native replay passed.'
