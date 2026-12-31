#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
(cd ..; python3 -I audit.py)
"$LEAN36" --version | grep -F '4.36.0'
python3 -I emit.py | diff -u Joint.obl -
python3 -I charts.py obl | diff -u chart/Charts.obl -
for f in ring charts;do python3 -I "$f.py" | diff -u "$f.json" -;done
python3 -I bound.py | diff -u bounds.json -
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log chart/cert.log; then exit 1; fi
python3 -I native.py & a=$!
python3 -I chart/native.py & b=$!
wait "$a"
wait "$b"
echo '11 formal and native replay passed'
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '11 complete replay passed'
