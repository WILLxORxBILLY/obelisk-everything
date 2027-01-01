#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
for f in contact words prices checks; do
  python3 -I "$f.py" | diff -u "$f.json" -
  echo "$f passed"
done
for n in 6 8; do python3 -I native.py "$n" | diff -u "$n/Bridge$n.obl" -; done
"$LEAN36" -DwarningAsError=true Square.lean | diff -u square.log -
if grep -E 'sorryAx|error:' square.log; then exit 1;fi
(cd ..;python3 -I audit.py;python3 -I replay.py Bridge6;python3 -I replay.py Bridge8)
python3 -I plates.py
git diff --exit-code -- lab.html marks.svg price.svg holds.svg
echo '13 passed'
