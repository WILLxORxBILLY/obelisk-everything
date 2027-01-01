#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute path to verified obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
cd "$(dirname "$0")"
L=${LEAN415:-lean}
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
"$L" --version|grep 'version 4.15.0'
table(){
    local tag=$1
    shift
    "$@"|tee "$tmp/out"
    diff -u "../evidence/sc-$tag.txt" "$tmp/out"
}
table formal "$L" -DwarningAsError=true -o "$tmp/Cut.olean" Cut.lean
if grep -qE 'sorryAx|declaration uses .*sorry' ../evidence/sc-formal.txt; then exit 1; fi
table cut python3 cut.py
table native python3 switch.py
table reverse python3 ../native.py Transfer.obl
