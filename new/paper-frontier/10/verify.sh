#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
(cd ..; python3 -I audit.py)
"$LEAN36" --version | grep -F '4.36.0'
packet=729095596ed18bb4ae225567925f6ae917db65e1:new/joint-acquisition-frontier
for pair in 'verify checks' 'reuse-check reuse-checks'; do
  read -r js receipt <<<"$pair"
  git show "$packet/$js.mjs" | node --input-type=module | diff -u <(git show "$packet/$receipt.json") -
done
python3 -I switch.py | diff -u Switch.obl -
python3 -I route.py | diff -u route/check.json -
python3 -I route.py obl | diff -u route/Route.obl -
python3 -I check.py | diff -u evidence.json -
python3 -I panels.py | diff -u panels.json -
python3 -I receipt.py
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log route/cert.log; then exit 1; fi
python3 -I native.py & a=$!
python3 -I route/native.py & b=$!
wait "$a"
wait "$b"
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '10 full replay passed'
