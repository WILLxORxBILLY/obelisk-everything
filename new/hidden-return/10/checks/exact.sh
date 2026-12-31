#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Orbit.lean >proof/Orbit.log
test "$(grep -c 'axioms' proof/Orbit.log)" = 15
echo "Orbit 15 checked"
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 verify.py >checks/hull.log
cat checks/hull.log
python3 sharp.py >checks/sharp.log
cat checks/sharp.log
python3 radial.py "$1"
python3 five.py "$1"
rustc -D warnings -C overflow-checks=yes -O checks/verify.rs -o "$1/check10"
"$1/check10" "$1"
