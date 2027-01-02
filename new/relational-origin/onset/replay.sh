#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute path to the pinned native interpreter}"
export PYTHONDONTWRITEBYTECODE=1
cd "$(dirname "$0")"
L=${LEAN415:-lean}
"$L" --version | grep 'version 4.15.0'
out=$(mktemp)
trap 'rm -f "$out"' EXIT
table(){
  local tag=$1
  shift
  "$@" | tee "$out"
  diff -u "../evidence/on-$tag.txt" "$out"
}
table lean "$L" -DwarningAsError=true Return.lean
if grep -E 'sorryAx|declaration uses .*sorry' ../evidence/on-lean.txt; then exit 1;fi
table rings python3 rings.py
table diamond python3 diamond.py
table arity python3 arity.py
table native python3 fixture.py
table reversed python3 ../native.py FirstE.obl FirstU.obl
python3 build.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]]; then table visual python3 visual.py; fi
echo 'Reports 85–86 replayed'
