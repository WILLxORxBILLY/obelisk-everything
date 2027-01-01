#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?set absolute path to Lean 4.36.0}"
: "${NODE_PATH:?set npm dependency path}"
t=$(mktemp -d)
export TMPDIR="$t"
(cd ..; python3 -I audit.py)
python3 states.py
python3 panel.py|diff -u fixture.json -
python3 emit.py|diff -u Witness.obl -
python3 memory.py|diff -u memory.txt -
python3 -I native.py >"$t/build.log" 2>&1 &
p=$!
"$LEAN36" -DwarningAsError=true Law.lean|diff -u law.log -
if grep -E 'sorryAx|error:' law.log cert.log;then exit 1;fi
python3 sweeps.py|diff -u prices.txt -
python3 chord.py|diff -u chord.txt -
python3 flags.py|diff -u flaglog.txt -
python3 ledger.py|diff -u ledger.txt -
python3 cad.py "$t/Transit.step"|diff -u cad.txt -
wait "$p" || { tail -25 "$t/build.log";exit 1; }
tail -1 "$t/build.log"
echo 'mathematical and native controls passed'
python3 figures.py
python3 bundle.py
python3 browser.py "$t"
for x in events clocks scaling probes;do cmp "$t/$x.svg" "$x.svg";done
git diff --exit-code -- atlas.html wires.svg routes.svg map.svg overtake.svg depend.svg pivots.svg
echo 'visual controls passed'
