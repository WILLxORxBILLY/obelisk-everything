#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute path to the pinned native interpreter}"
export PYTHONDONTWRITEBYTECODE=1
cd "$(dirname "$0")"
L=${LEAN415:-lean}
C=${CXX:-g++}
"$L" --version | grep 'version 4.15.0'
"$C" --version | sed -n 1p
python3 --version
tmp=$(mktemp -d)
trap 'rm -f "$tmp/result" "$tmp/prep" "$tmp/independent"; rmdir "$tmp"' EXIT
table(){
  local label=$1
  shift
  "$@" | tee "$tmp/result"
  diff -u "../evidence/ov-$label.txt" "$tmp/result"
}
table lean "$L" -DwarningAsError=true Overlap.lean
table fork "$L" -DwarningAsError=true Fork.lean
if grep -E 'sorryAx|declaration uses .*sorry' ../evidence/ov-{lean,fork}.txt; then exit 1;fi
for exe in prep independent;do "$C" -std=c++17 -O3 -Wall -Wextra -Werror "$exe.cpp" -o "$tmp/$exe";done
table rigidity python3 rigid.py
table prep "$tmp/prep"
table guards python3 coverage7.py
table independent "$tmp/independent"
table banks python3 bank.py
table owner python3 owner.py
table native python3 native_loop.py
table future python3 futures.py
table reversed python3 ../native.py Mobile*.obl
table neg-future python3 ../native.py Future*.obl
python3 render.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]]; then table visual python3 visual.py; fi
echo 'Reports 87–88 replayed'
