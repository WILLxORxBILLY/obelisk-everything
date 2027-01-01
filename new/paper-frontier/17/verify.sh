#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
(cd ..;python3 -I replay.py Full >"$tmp/replay" 2>&1 && tail -1 "$tmp/replay") &
native=$!
python3 -I perm.py
python3 -I integral.py | diff -q large.json -
python3 -I upper.py |diff -q upper.json -
python3 -I lower.py |diff -u lower.log -
python3 -I formal.py |diff -q Selector.lean -
lean -DwarningAsError=true Selector.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Full.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I viewer.py "$tmp"
git diff --exit-code -- Lab.html Exchange.svg Witness.svg Exclusion.svg
(cd ..;python3 -I audit.py)
wait "$native"
echo "17 passed. Logs and plate previews in $tmp"
