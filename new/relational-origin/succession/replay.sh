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
table compose "$L" -DwarningAsError=true -o "$tmp/Composition.olean" Composition.lean
if grep -qE 'sorryAx|declaration uses .*sorry' ../evidence/sc-compose.txt; then exit 1; fi
table classes python3 compose.py
table gates python3 gates.py
table seams python3 seam.py
table path python3 programs.py
table revpaths python3 ../native.py Temporal*.obl Terminal*.obl Shadows*.obl
(cd ../live && "$L" -DwarningAsError=true -o "$tmp/Version.olean" Version.lean | diff -u ../evidence/live-Tag.txt -)
python3 render.py
if [[ "${1:-}" == --visual ]]; then table visual python3 visual.py; fi
echo 'Reports 71–73 replayed'
