#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
(cd ..;python3 -I audit.py)
(cd ../13;for s in cut signed bill; do python3 -I "$s.py"|diff -u "$s.json" -;done)
for s in triangle sharp groups cycle;do python3 -I "$s.py"|diff -u "$s.json" -; done
python3 -I certify.py | diff -u Local.lean -
python3 -I emit.py | diff -u Child.obl -
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
"$LEAN36" -DwarningAsError=true Local.lean | diff -u local.log -
if grep -E 'sorryAx|error:' law.log local.log cert.log; then exit 1;fi
python3 -I native.py
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '14 complete replay passed'
