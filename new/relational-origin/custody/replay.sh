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
  diff -u "../evidence/cu-$tag.txt" "$out"
}
table lean "$L" -DwarningAsError=true Guard.lean
if grep -E 'sorryAx|declaration uses .*sorry' ../evidence/cu-lean.txt; then exit 1;fi
table experiment python3 experiment.py
table native python3 native_cases.py
table reverse python3 ../native.py WitnessE.obl WitnessU.obl
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]]; then table visual python3 test_view.py; fi
echo 'Reports 76–77 replayed'
