#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
(cd ..; python3 -I audit.py)
"$LEAN36" --version | grep '4.36.0'
"$LEAN36" -DwarningAsError=true -DmaxHeartbeats=4000000 Mixed.lean | diff -u lean.log -
! grep -E 'sorryAx|error:' lean.log cert.log
python3 -I hull.py check | diff -u hull.log -
python3 -I vertices.py | diff -u Vertices.lean -
"$LEAN36" -DwarningAsError=true Vertices.lean | diff -u vertices.log -
python3 -I coefficients.py | diff -u coefficients.json -
python3 -I attack.py | diff -u attack.json -
python3 -I native.py
python3 -I plates.py
git diff --exit-code -- '*.svg'
echo '08 full replay passed'
