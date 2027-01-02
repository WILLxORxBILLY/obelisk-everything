#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?set absolute path to Lean 4.36.0}"
: "${NODE_PATH:?set npm dependency path}"
t=$(mktemp -d)
export TMPDIR="$t"
echo "Replaying in $t"
(cd ..; python3 -I audit.py)
python3 -I native.py >"$t/native.log" 2>&1 &
p=$!
for a in Carrier Feedback Projection Fork Law; do
    "$LEAN36" -DwarningAsError=true "$a.lean" | diff -u "${a,,}.log" -
done
if grep -E 'sorryAx|error:' *.log;then exit 1;fi
python3 rotate.py | diff -u rotations.json -
python3 emit.py | diff -u Spin.obl -
python3 gather.py | diff -u gather.json -
python3 audit21.py | diff -u evidence.txt -
python3 attack.py | diff -u attack.txt -
python3 scale.py | diff -u scale.json -
python3 cad.py "$t/Carrier.step" | diff -u cad.txt -
python3 plates.py
python3 bundle.py
python3 browser.py "$t"
for x in history graph life codes depth matrix short nest strip sweeps;do cmp "$x.svg" "$t/$x.svg";done
git diff --exit-code --stat -- atlas.html map.svg scope.svg
wait "$p" || { tail -20 "$t/native.log";exit 1; }
tail -1 "$t/native.log"
echo 'Lean, native, geometry and integer ledgers passed'
if [[ "${LARGE:-1}" == 1 ]];then
    for a in cube four packed sweep; do
        g++ -std=c++17 -march=native -O3 "$a.cpp" -o "$t/$a"
    done
    g='J?AA@AOU@I?'
    for i in 1 2 16 64 1024;do
        "$t/cube" "$g" 4 128 "$i" | diff -u "cube$i.txt" -
    done
    "$t/four" "$g" 4 128 1024 64 30 | diff -u four.txt -
    "$t/four" "$g" 4 128 1024 32 30 | diff -u gate.txt -
    "$t/sweep" | diff -u sweep.txt -
    "$t/sweep" control | diff -u positive.txt -
    "$t/packed" 1 55 | diff -u five.txt -
    echo 'Full projected searches passed'
fi
echo "Checkpoint 21 passed"
