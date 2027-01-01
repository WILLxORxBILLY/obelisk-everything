#!/bin/sh
set -eu
lean -j1 -DwarningAsError=true proof/Shifts.lean >proof/Shifts.log
test "$(grep -c axioms proof/Shifts.log)" = 3
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom |^opaque |native_decide' proof/*;then exit 1;fi
echo '3 additional Lean declarations checked'
python3 shift.py "$1"
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/shifts.rs -o "$1/shifts20"
"$1/shifts20"
