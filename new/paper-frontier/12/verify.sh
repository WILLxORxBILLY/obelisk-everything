#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
for f in game source bill seal optimize atlas; do
  out=$f
  if [[ $f = game ]]; then out=witness; fi
  python3 -I "$f.py" | diff -u "$out.json" -
  echo "$f passed"
done
python3 -I native.py | diff -u Joint.obl -
python3 -I native.py 8 | diff -u eight/Twin.obl -
"$LEAN36" -DwarningAsError=true Cuts.lean | diff -u cuts.log -
if grep -E 'sorryAx|error:' cert.log cuts.log; then exit 1;fi
(cd ..;python3 -I audit.py;python3 -I replay.py Joint;python3 -I replay.py Twin)
python3 -I plates.py
git diff --exit-code -- lab.html pack.svg game.svg pools.svg price.svg
echo '12 passed'
