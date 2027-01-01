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
  diff -u "../evidence/ct-$tag.txt" "$out"
}
table lean "$L" -DwarningAsError=true Contact.lean
if grep -E 'sorryAx|declaration uses .*sorry' ../evidence/ct-lean.txt; then exit 1;fi
table net python3 network.py
table synth python3 synth.py
table compiler python3 compiler.py
table plain python3 native_cases.py
table gate python3 gate.py
table line python3 install.py
table reverse python3 ../native.py Plain.obl ContactE.obl ContactU.obl LineE.obl LineU.obl
python3 build.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]]; then table visual python3 visual.py; fi
echo 'Reports 82–84 replayed'
