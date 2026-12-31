#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Windows.lean >proof/Windows.log
test "$(grep -c 'axioms' proof/Windows.log)" = 10
echo "Windows 10 checked"
lean -j1 -DwarningAsError=true proof/Skew.lean >proof/Skew.log
test "$(grep -c 'axioms' proof/Skew.log)" = 3
echo "Skew 3 checked"
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
rustc -D warnings -C overflow-checks=yes -O checks/recheck.rs -o "$1/check12"
"$1/check12"
python3 sector.py
python3 density.py
python3 checks/exclude.py
python3 checks/gaps.py
python3 drift.py
