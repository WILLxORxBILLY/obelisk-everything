#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
(cd ..; python3 -I audit.py)
"$LEAN36" --version | grep -F '4.36.0'
python3 -I closure.py | diff -u census.json -
for a in context machine wide echo;do python3 -I "$a.py" | diff -u "$a.json" -;done
python3 -I emit.py | diff -u Carrier.obl -
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log; then exit 1; fi
python3 -I native.py
echo '12 formal and native replay passed'
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '12 complete replay passed'
