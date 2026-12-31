#!/bin/sh
set -eu
export LEAN_PATH="$1/lean"
lean -j1 -DwarningAsError=true proof/Overlap.lean >proof/Overlap.log
test "$(grep -c 'axioms' proof/Overlap.log)" = 4
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/Overlap.*;then exit 1;fi
echo 'Overlap 4 checked'
rustc -D warnings -C overflow-checks=yes -O checks/overlap.rs -o "$1/overlap"
"$1/overlap"
python3 boundary.py
