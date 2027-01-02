#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
(python3 -I run_native.py >"$tmp/replay" 2>&1 && tail -1 "$tmp/replay") &
native=$!
while read -r rev path hash;do
  test "$(git rev-parse "$rev:$path")" = "$hash"
  test "$(git cat-file blob "$hash"|git hash-object --stdin)" = "$hash"
done <sources.txt
(cd ../18;python3 -I product.py|diff -u product.log -;python3 -I verifycube.py)
for name in axis ties schedule roots;do python3 -I "$name.py"|diff -u "$name.log" -;done
python3 -I formal.py |diff -q Exterior.lean -
lean -DwarningAsError=true Exterior.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Axis.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I viewer.py "$tmp"
git diff --exit-code -- roots.json loops.json schedule.json ties.json Lab.html Returns.svg Recovery.svg Ties.svg
(cd ..;python3 -I audit.py)
wait "$native"
echo "19 passed. Logs and plate previews in $tmp"
