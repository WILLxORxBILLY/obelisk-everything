#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
pin=729095596ed18bb4ae225567925f6ae917db65e1:new/joint-acquisition-frontier
for item in verify:checks reuse-check:reuse-checks; do
  git show "$pin/${item%:*}.mjs" > "$work/code.mjs"
  git show "$pin/${item#*:}.json" > "$work/peer"
  node "$work/code.mjs" | diff -u "$work/peer" -
done
(cd ../07-walk && "$LEAN36" -DwarningAsError=true -o "$work/Acquisition.olean" Acquisition.lean | diff -u lean.log -)
LEAN_PATH="$work" "$LEAN36" -DwarningAsError=true Late.lean | diff -u late.log -
"$LEAN36" -DwarningAsError=true Cut.lean | diff -u cut.log -
for item in native:Borrow.obl route/native:route/Route.obl repair:repair.log risk:risk.json route:route.json walk:walk.json panel:panel.json check:checks.log; do
  echo "$item"
  python3 -I "${item%:*}.py" | diff -u "${item#*:}" -
done
(cd .. && python3 -I audit.py && python3 -I replay.py Borrow && python3 -I replay.py Route)
python3 -I plates.py
git diff --exit-code -- lab.html wires.svg detectors.svg memory.svg
echo '10 passed'
