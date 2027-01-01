#!/usr/bin/env bash
set -euo pipefail
: "${B:?Set B to the absolute path to the pinned obelisk-lang}"
L=${LEAN415:-lean}
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd "$(dirname "$0")"
"$L" --version | grep -F 'version 4.15.0'
run_table(){
    local tag=$1
    shift
    "$@" | tee "$tmp/out"
    diff -u "../evidence/live-$tag.txt" "$tmp/out"
}
run_table incidence "$L" -DwarningAsError=true -o "$tmp/Incidence.olean" Incidence.lean
if grep -Eq 'sorryAx|declaration uses .*sorry' ../evidence/live-incidence.txt; then exit 1; fi
run_table model python3 -u model.py
run_table native python3 -u bound.py
run_table reverse python3 ../native.py Entry*.obl Fast*.obl Control.obl Stale.obl Graph.obl
echo 'Report 67 replayed'
