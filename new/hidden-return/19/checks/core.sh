#!/bin/sh
set -eu
export PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8
sh checks/peers.sh "$1" >checks/peers.log
export LEAN_PATH="$1/lean19"
lean -j1 -DwarningAsError=true proof/Time.lean >proof/Time.log
test "$(grep -c 'depends on axioms\|does not depend on any axioms' proof/Time.log)" = 14
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom |^opaque ' proof/* source/*.lean checks/peers.log;then exit 1;fi
echo 'Five original Lean modules, 14 new declarations. bv_decide dependencies in logs.'
python3 live.py
python3 continuation.py
python3 clock.py
python3 orders.py
rustc -O -D warnings -C overflow-checks=yes checks/independent.rs -o "$1/independent19"
"$1/independent19" >checks/rust.log
cat checks/rust.log
python3 controls.py "$1" >checks/native.log
cat checks/native.log
sh checks/verify.sh "$1"
if grep -nE 'sorryAx|\bsorry\b|\badmit\b' native/EndChecked.lean native/End.checked.log;then exit 1;fi
