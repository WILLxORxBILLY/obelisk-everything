#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
g++ -O3 -std=c++17 -fPIC -shared angles.cpp -o "$tmp/angles.so"
python3 geometry.py
export ANGLE_LIB="$tmp/angles.so"
log=solver.log
if [[ -n ${EXTRA_CUTS:-} ]];then log=extended.log;else python3 -u control.py |diff -u control.log -;fi
python3 -u solver.py |tee "$tmp/result" |diff -u "$log" -
echo "82 cases closed, log in $tmp/result"
