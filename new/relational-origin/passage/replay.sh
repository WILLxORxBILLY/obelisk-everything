#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute path to the pinned native interpreter}"
export PYTHONDONTWRITEBYTECODE=1
cd "$(dirname "$0")"
L=${LEAN415:-lean}
"$L" --version | grep 'version 4.15.0'
out=$(mktemp)
table(){
  local tag=$1
  shift
  "$@" | tee "$out"
  diff -u "../evidence/pa-$tag.txt" "$out"
}
table role "$L" -DwarningAsError=true Role.lean
table signed "$L" -DwarningAsError=true Signed.lean
if grep -E 'sorryAx|declaration uses .*sorry' ../evidence/pa-{role,signed}.txt; then exit 1;fi
table check python3 check.py
table fixtures python3 fixtures.py
table reverse python3 ../native.py Triangle.obl PathE.obl PathU.obl
python3 render.py
if [[ "${1:-}" == --visual ]]; then table visual python3 visual.py; fi
echo 'Reports 74–75 replayed'
