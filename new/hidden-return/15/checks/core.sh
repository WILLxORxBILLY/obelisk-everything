#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Forecast.lean >proof/Forecast.log
test "$(grep -c 'axioms' proof/Forecast.log)" = 9
mkdir -p "$1/peer15"
cp source/*.lean "$1/peer15/"
(cd "$1/peer15";export LEAN_PATH="$PWD"; lean -j1 -o PairFold.olean PairFold.lean; lean -j1 Walk.lean) >proof/Peer.log
test "$(grep -c 'axioms' proof/Peer.log)" = 5
echo 'Forecast 9 and pinned Walk 5 checked'
rustc -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/rust15"
"$1/rust15"
for f in phase checks/dual counter transfer walk margin native_controls;do python3 "$f.py";done
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log;then exit 1;fi
