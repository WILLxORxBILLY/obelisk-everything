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
  diff -u "../evidence/rs-$tag.txt" "$out"
}
table lean "$L" -DwarningAsError=true Factor.lean
if grep -E 'sorryAx|declaration uses .*sorry' ../evidence/rs-lean.txt; then exit 1;fi
table carry python3 carry.py
table verify python3 verify.py
table pressure python3 pressure.py
table native python3 fixtures.py
table reverse python3 ../native.py Offer.obl RailsE.obl RailsU.obl
python3 build.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]]; then table visual python3 visual.py; fi
echo 'Reports 80–81 replayed'
