#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?set absolute path to Lean 4.36.0}"
: "${NODE_PATH:?set npm dependency path}"
t=$(mktemp -d)
export TMPDIR="$t"
(cd ..; python3 -I audit.py)
python3 -I native.py >"$t/native.log" 2>&1 &
p=$!
"$LEAN36" -DwarningAsError=true Law.lean | diff -u law.log -
"$LEAN36" -DwarningAsError=true Flag.lean | diff -u flag.log -
"$LEAN36" -DwarningAsError=true Crowd.lean | diff -u crowd.log -
if grep -E 'sorryAx|error:' law.log flag.log crowd.log cert.log;then exit 1;fi
python3 certificate.py | diff -u certificate.json -
python3 complete.py | diff -u completion.json -
python3 rewrite.py | diff -u rewrite.txt -
python3 rotate.py | diff -u rotations.json -
python3 emit.py | diff -u Spin.obl -
python3 attack.py | diff -u attack.txt -
python3 scale.py | diff -u scale.json -
echo "Ledger, decoding, finite prices and Lean passed"
python3 cad.py "$t/Flow.step" | diff -u cad.txt -

python3 plates.py
python3 bundle.py
python3 browser.py "$t"
for x in history graph life codes short arch tensor;do cmp "$x.svg" "$t/$x.svg";done
git diff --exit-code --stat -- atlas.html map.svg ledger.svg sparse.svg edits.svg
wait "$p" || { tail -20 "$t/native.log";exit 1; }
tail -1 "$t/native.log"
if [[ "${CENSUS:-1}" == 1 ]];then ./census.sh;fi
echo "Checkpoint 20 passed"

