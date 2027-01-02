#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
echo "Replay directory $tmp"
python3 -I run_native.py >"$tmp/native" 2>&1 &
native=$!
( python3 -I cells.py |diff -u cells.log - ; python3 -I cells.py --one|diff -u one.log - ; python3 -I linked.py|diff -u linked.log - ) &
geo=$!
( python3 -I split.py|diff -u split.log -; python3 -I axis25.py|diff -u axis.log - ) &
branch=$!
(cd ../24; for p in anchor density five;do python3 -I "$p.py" |diff -u "$p.log" -;done;python3 -I fold.py|diff -q fold.json -) &
fold=$!
lean -DwarningAsError=true Window.lean|diff -u window.log -
python3 -I window.py|diff -u reach.log -
lean -DwarningAsError=true Closure.lean|diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log window.log cert.log;then exit 1;fi
python3 -I native.py|diff -q Circuit.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I control.py|diff -u control.log -
python3 -I control.py --one|diff -u control1.log -
(cd ../17;python3 -I upper.py |diff -q upper.json -)
(cd ../22;python3 -I sheets.py|diff -u sheets.log -)
(cd ../24;python3 -I counter.py |diff -u counter.log -)
python3 -I viewer.py "$tmp"
git diff --exit-code -- Lab.html Circuit.svg Schedule.svg Split.svg Window.svg
(cd ..;python3 -I audit.py)
wait "$fold";wait "$branch";wait "$geo";wait "$native"
tail -1 "$tmp/native"
echo 'Checkpoint 25 passed.'
