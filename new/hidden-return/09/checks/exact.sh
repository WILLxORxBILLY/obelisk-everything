#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
sh checks/core.sh "$1"
lean -j1 -DwarningAsError=true proof/Boundary.lean >proof/Boundary.log
test "$(grep -c 'axioms' proof/Boundary.log)" = 9
echo "Boundary 9 checked"
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 menu.py
python3 checks/audit.py "$1"
rustc -D warnings -C overflow-checks=yes -O checks/verify.rs -o "$1/check09"
"$1/check09" "$1/linear.txt"
python3 decide.py
python3 records.py
