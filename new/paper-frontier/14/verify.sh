#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
tmp=$(mktemp -d)
python3 -I solve.py | diff -q results.json -
g++ -O3 -std=c++17 cover.cpp -o "$tmp/cover"
python3 -I audit14.py "$tmp/cover" | diff -u audit.json -
python3 -I formal.py | diff -u Atlas.lean -
"$LEAN36" -DwarningAsError=true Atlas.lean | diff -u formal.log -
if grep -E 'sorryAx|error:' formal.log 6/cert.log 8/cert.log; then exit 1;fi
for n in 6 8; do python3 -I native.py "$n" | diff -q "$n/Atlas$n.obl" -; done
echo 'integer, square, schedule, Lean and source checks passed'
for n in 6 8;do
  (cd ..;python3 -I replay.py Atlas$n >"$tmp/replay$n" 2>&1 && tail -1 "$tmp/replay$n") &
  eval "p$n=$!"
done
cp results.json cad.py "$tmp/"
(cd "$tmp";python3 -I cad.py >model.json) &
pcad=$!
python3 -I bundle.py
python3 -I test.py "$tmp"
python3 -I plates.py
wait "$p6";wait "$p8";wait "$pcad"
diff -u model.json "$tmp/model.json"
diff -u parts.csv "$tmp/parts.csv"
git diff --exit-code -- Atlas.html Orders.svg Schedules.svg Petersen.svg
(cd ..;python3 -I audit.py)
echo "14 passed. Logs and rebuilt solids in $tmp"
