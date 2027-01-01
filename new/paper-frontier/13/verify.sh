#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
(cd ..;python3 -I audit.py)
(cd ../12; python3 -I closure.py | diff -u census.json -; python3 -I wide.py | diff -u wide.json -;python3 -I machine.py | diff -u machine.json -)
for s in cut signed fixtures bill;do python3 -I "$s.py" | diff -u "$s.json" -;done
python3 -I emit.py | diff -u Joint.obl -
python3 -I tape.py | diff -u tape/Tape.obl -
"$LEAN36" -DwarningAsError=true Closure.lean | diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log tape/cert.log;then exit 1;fi
python3 -I native.py
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '13 complete replay passed'
