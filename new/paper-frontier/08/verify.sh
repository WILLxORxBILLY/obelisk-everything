#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
"$LEAN36" -DwarningAsError=true Six.lean | diff -u lean.log -
(cd ../07-walk && "$LEAN36" -DwarningAsError=true Acquisition.lean | diff -u lean.log -)
python3 -I orders.py | diff -u orders.json -
python3 -I finite.py | diff -u finite.json -
python3 -I design.py 8 3 10 | diff -u example.json -
python3 -I signals.py | diff -u signals.json -
python3 -I native.py | diff -u Cycles.obl -
python3 -I checks.py | diff -u checks.log -
python3 -I plates.py
git diff --exit-code -- basis.svg moment.svg signal.svg
(cd .. && python3 -I audit.py && python3 -I replay.py Cycles)
