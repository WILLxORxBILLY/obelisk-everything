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
if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/out"; then exit 1; fi
run_table closure python3 -u closure.py
run_table native python3 -u native_cut.py
run_table negate python3 ../native.py Cut.obl Terms.obl
(cd ../next;run_table squares python3 ../native.py Actual6.obl Actual8.obl)
run_table peers python3 -u peers.py
echo 'Reports 62–63 replayed'
