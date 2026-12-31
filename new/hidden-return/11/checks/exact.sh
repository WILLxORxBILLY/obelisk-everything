#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Capacity.lean >proof/Capacity.log
test "$(grep -c 'axioms' proof/Capacity.log)" = 15
echo "Capacity 15 checked"
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
rustc -D warnings -C overflow-checks=yes -O checks/verify.rs -o "$1/check11"
"$1/check11"
python3 clocks.py >checks/clock.log
cat checks/clock.log
python3 boxes.py >checks/boxes.log
cat checks/boxes.log
python3 checks/box_test.py
sh checks/face.sh
