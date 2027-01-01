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
run_table Tag "$L" -DwarningAsError=true -o "$tmp/Version.olean" Version.lean
run_table version python3 -u version.py
run_table guard python3 -u guard.py
run_table negative python3 ../native.py Colors.obl
run_table Sign "$L" -DwarningAsError=true -o "$tmp/Sign.olean" Sign.lean
run_table discharge python3 -u discharge.py
run_table signed-neg python3 ../native.py Discharge.obl
if grep -Eq 'sorryAx|declaration uses .*sorry' ../evidence/live-{Tag,Sign}.txt; then exit 1; fi
python3 render.py
if [[ "${1:-}" == --visual ]]; then run_table visual python3 -u visual.py; fi
echo 'Reports 67–70 replayed'
