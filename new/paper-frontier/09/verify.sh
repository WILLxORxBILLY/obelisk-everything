#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
(cd ..; python3 -I audit.py)
"$LEAN36" --version | grep '4.36.0'
python3 -I certify.py | diff -u integer.log -
python3 -I emit.py | diff -u Transport.lean -
"$LEAN36" -DwarningAsError=true Transport.lean | diff -u transport.log -
"$LEAN36" -DmaxHeartbeats=4000000 -DwarningAsError=true Verify.lean | diff -u verify.log -
(cd ../08; "$LEAN36" -DwarningAsError=true -DmaxHeartbeats=4000000 Mixed.lean | diff -u lean.log -)
if grep -E 'sorryAx|error:' transport.log verify.log cert.log; then exit 1; fi
python3 -I assembly.py |diff -u assembly.json -
python3 -I assembly.py obl|diff -u Assembly.obl -
python3 -I attack.py|diff -u attack.json -
python3 -I native.py
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '09 full replay passed'
