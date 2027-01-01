#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?absolute path to Lean 4.36.0}"
: "${NODE_PATH:?set to temporary npm node_modules}"
t=$(mktemp -d)
export TMPDIR="$t"
(cd ..; python3 -I audit.py)
python3 base.py|diff -u base.txt -
python3 data.py|diff -u data.json -
python3 tail.py|diff -u tail.json -
python3 emit.py|diff -u Witness.obl -
"$LEAN36" -DwarningAsError=true Law.lean|diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log;then exit 1;fi
python3 -I native.py >"$t/log" 2>&1 || { tail -30 "$t/log";exit 1; }
tail -1 "$t/log"
python3 cad.py "$t"|diff -u cad.txt -
python3 bundle.py
python3 figures.py
python3 browser.py "$t"
for fn in sectionA sectionB frontier scaling;do cmp "$fn.svg" "$t/$fn.svg";done
git diff --exit-code -- atlas.html traffic.svg probes.svg map.svg flat.svg chord.svg core.svg cut.svg repair.svg
echo 'Controls passed'
if [[ ${1:-} != --controls ]];then ./exact.sh;fi
