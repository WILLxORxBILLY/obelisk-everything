#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute path to the pinned obelisk-lang required}"
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
C="${CXX:-g++}"
L="${LEAN415:-lean}"
"$L" --version | grep 'version 4.15.0'
"$C" --version | sed -n 1p
python3 --version
tmp=$(mktemp -d)
trap 'rm -f "$tmp/result" "$tmp/prep";rmdir "$tmp"' EXIT
check(){
  local name=$1
  shift
  "$@" | tee "$tmp/result"
  diff -u "$name.txt" "$tmp/result"
}
"$C" -std=c++17 -O3 -Wall -Wextra -Werror prep.cpp -o "$tmp/prep"
check prep "$tmp/prep"
for file in Pair Service Geometry;do
  check "${file,,}-lean" "$L" -DwarningAsError=true "$file.lean"
done
if grep -E 'sorryAx|declaration uses .*sorry' *-lean.txt;then exit 1;fi
for k in core odd poll delay geometry concord;do check "$k" python3 "$k.py";done
check native python3 native_pair.py
check interrupted python3 native_delay.py
check native-geometry python3 native_geometry.py
check reverse python3 ../native.py Joint*.obl
check interrupted-reverse python3 ../native.py InterruptedE.obl
check geometry-reverse python3 ../native.py Geometry*.obl
python3 render.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]];then check visual python3 visual.py;fi
echo 'Reports 89–91 replayed'
