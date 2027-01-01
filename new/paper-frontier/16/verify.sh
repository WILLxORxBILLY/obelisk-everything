#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?set the absolute path to Lean 4.36.0}"
: "${NODE_PATH:?set to npm node_modules with three and esbuild}"
t=$(mktemp -d)
export TMPDIR="$t"
(cd ..; python3 -I audit.py)
python3 -I stars.py | diff -u stars.json -
g++ -O3 -std=c++17 meet.cpp -o "$t/meet"
g++ -O3 -std=c++17 full.cpp -o "$t/full"
"$t/full" | diff -u full.txt -
python3 checks.py
python3 panels.py | diff -u panels.json -
python3 emit.py | diff -u Witness.obl -
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log; then exit 1;fi
python3 scan.py > "$t/small" &
a=$!
python3 frontier.py "$t/meet" > "$t/large" &
b=$!
python3 -I native.py >"$t/build.log" 2>&1 || { tail -40 "$t/build.log";exit 1; }
tail -2 "$t/build.log"
wait "$a";cmp "$t/small" scan8.json
wait "$b";cmp "$t/large" frontier.json
echo 'Full census reproduced'
python3 -I cad.py "$t/K9.step"
python3 -I figures.py
python3 -I bundle.py
python3 -I plates.py "$t"
for s in sign ranks uniform maxima bill complete; do cmp "$t/$s.svg" "$s.svg";done
cmp "$t/K9.glb" K9.glb
git diff --exit-code -- atlas.html map.svg patch.svg
echo '16 complete replay passed'
