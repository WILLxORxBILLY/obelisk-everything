#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
for s in joint many mount;do python3 -I "$s.py" |diff -q "$s.json" -;done
python3 -I formal.py |diff -u Exchange.lean -
lean -DwarningAsError=true Exchange.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log 6/cert.log 8/cert.log;then exit 1;fi
for n in 6 8; do python3 -I native.py "$n" |diff -q "$n/Track$n.obl" -;done
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" 6 8 |diff -u independent.log -
echo 'grade, state, orbit, kernel, native source and independent replay passed'
for n in 6 8;do
  (cd ..;python3 -I replay.py Track$n >"$tmp/replay$n" 2>&1 && tail -1 "$tmp/replay$n") &
  eval "p$n=$!"
done
wait "$p6";wait "$p8"
python3 -I viewer.py "$tmp"
git diff --exit-code -- Lab.html Junction.svg Routes.svg Triangles.svg Fold.svg
(cd ..;python3 -I audit.py)
echo "16 passed. Logs and plate previews in $tmp"
