#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
echo "Logs in $tmp"
test "${1:-}" = "--receipts" || test "$#" = 0
if [[ $# == 0 ]];then
  bash verify_rank.sh
  bash sectors.sh
  python3 -I finalrays.py |diff -u rays.log -
  python3 -I words.py |diff -u words.log -
  git diff --exit-code HEAD -- remaining.txt
  python3 -I orbits.py |diff -u orbits.log -
  pids=()
  for i in 0 1 2 3;do
    python3 -u planes.py $(seq "$i" 4 39) >"$tmp/g$i" &
    pids+=($!)
  done
  for p in "${pids[@]}";do wait "$p";done
  cat "$tmp"/g? | sort -n |diff -u planes.log -
  python3 -u axis40.py |diff -u axis40.log -
fi
python3 -I run_native.py >"$tmp/native" 2>&1 &
native=$!
(cd ../17; python3 -I upper.py |diff -q upper.json -)
python3 -I coverage.py |diff -u coverage.log -
python3 -I finish.py |diff -u finish.log -
python3 -I stability.py |diff -u stability.log -
python3 -I formal.py |diff -q SignedSums.lean -
lean -DwarningAsError=true SignedSums.lean |diff -u sums.log -
lean -DwarningAsError=true Rigidity.lean |diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log sums.log cert.log;then exit 1;fi
python3 -I native.py |diff -q Axial.obl -
git show 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/checks/obl_eval2.py >"$tmp/eval.py"
python3 -I "$tmp/eval.py" . |diff -u independent.log -
python3 -I viewer.py "$tmp"
git diff --exit-code HEAD -- Lab.html Faces.svg Lift.svg Sums.svg Reuse.svg Transport.svg
(cd ..;python3 -I audit.py)
wait "$native"
tail -1 "$tmp/native"
echo "Checkpoint 21 passed ${1:-full replay}."
