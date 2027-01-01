#!/usr/bin/env bash
# From new/relational-origin. Native replay is substantially faster with an optimized build.
set -euo pipefail
: "${B:?Set B to the absolute path of the pinned obelisk-lang build}"
L=${LEAN415:-lean}
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd enable
"$L" --version | grep -F 'version 4.15.0'
run_table(){
    local tag=$1
    shift
    "$@" | tee "$tmp/out"
    diff -u "../evidence/en-$tag.txt" "$tmp/out"
}
run_table Local "$L" -DwarningAsError=true -o "$tmp/Local.olean" Local.lean
run_table Latch "$L" -DwarningAsError=true -o "$tmp/Latch.olean" Latch.lean
run_table Shift "$L" -DwarningAsError=true -o "$tmp/Shift.olean" Shift.lean
if grep -Eq 'sorryAx|declaration uses .*sorry' ../evidence/en-{Local,Latch,Shift}.txt; then exit 1; fi
run_table closure python3 -u closure.py
run_table native python3 -u native_cut.py
run_table axis python3 -u axis.py
run_table axis-neg python3 ../native.py Axis.obl
run_table shift python3 -u enlist.py
run_table shift-neg python3 ../native.py Shift.obl
run_table bridge python3 -u bridge.py
run_table volume python3 ../native.py Bridge.obl
run_table negate python3 ../native.py Cut.obl Terms.obl
(cd ../next;run_table squares python3 ../native.py Actual6.obl Actual8.obl)
run_table peers python3 -u peers.py
python3 render.py
if [[ "${1:-}" == --visual ]]; then run_table visual python3 -u visual.py; fi
echo 'Reports 62–66 replayed'
