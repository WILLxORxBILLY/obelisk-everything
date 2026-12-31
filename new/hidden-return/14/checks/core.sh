#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Boundary.lean >proof/Boundary.log
test "$(grep -c 'axioms' proof/Boundary.log)" = 9
echo 'Boundary 9 checked'
rustc -D warnings -C overflow-checks=yes -O checks/recheck.rs -o "$1/rust14"
"$1/rust14"
python3 edge.py
python3 modes.py
python3 support14.py
python3 receipts.py
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log;then exit 1;fi
python3 checks/audit.py
