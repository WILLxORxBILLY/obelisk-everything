#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
(cd ..;python3 -I audit.py)
for s in trees group check extra;do python3 -I "$s.py"|diff -u "$s.json" -; done
python3 -I emit.py | diff -u Search.obl -
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log; then exit 1;fi
python3 -I native.py
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '15 complete replay passed'
