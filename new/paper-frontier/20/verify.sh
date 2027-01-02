#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
bash check_solver.sh >"$tmp/check" 2>&1 &
solve=$!
python3 -I run_native.py >"$tmp/native" 2>&1 &
native=$!
python3 -I witness.py |diff -u witness.log -
python3 -I experiment.py |diff -u experiment.log -
python3 -I formal.py |diff -q Cylinder.lean -
lean -DwarningAsError=true Cylinder.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Stripe.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I viewer.py "$tmp"
git diff --exit-code --stat -- relation.json Lab.html Projection.svg Cylinder.svg Stripe.svg
(cd ..;python3 -I audit.py)
wait "$native"
tail -1 "$tmp/native"
wait "$solve"
cat "$tmp/check"
echo "20 passed. Logs in $tmp"
