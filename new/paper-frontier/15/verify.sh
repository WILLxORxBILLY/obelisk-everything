#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
python3 -I force.py | diff -q data.json -
python3 -I state.py 2>"$tmp/color.log" | diff -q state.json -
diff -u color.log "$tmp/color.log"
python3 -I syndrome.py | diff -q syndrome.log -
g++ -O3 -std=c++17 cover.cpp -o "$tmp/cover"
"$tmp/cover" | diff -u cover.log -
lean -DwarningAsError=true Return.lean | diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log 6/cert.log 8/cert.log; then exit 1;fi
for n in 6 8; do python3 -I native.py "$n" | diff -q "$n/Return$n.obl" -;done
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" 6 8 |diff -u independent.log -
for n in 6 8;do
  (cd ..;python3 -I replay.py Return$n >"$tmp/replay$n" 2>&1 && tail -1 "$tmp/replay$n") &
  eval "p$n=$!"
done
python3 -I viewer.py "$tmp"
git diff --exit-code -- Lab.html Record.svg Controller.svg Switch.svg
(cd ..;python3 -I audit.py)
wait "$p6";wait "$p8"
echo "15 passed. Logs and plate previews in $tmp"
