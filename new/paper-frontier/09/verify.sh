#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
"$LEAN36" -DwarningAsError=true Contract.lean | diff -u lean.log -
"$LEAN36" -DwarningAsError=true Residue.lean | diff -u residue.log -
python3 -I rigidity.py | diff -u rigidity.log -
python3 -I wedges.py | diff -u wedges.json -
python3 -I checks.py | diff -u checks.log -
python3 -I joint.py | diff -u joint.json -
python3 -I native.py | diff -u Trade.obl -
python3 -I plates.py
git diff --exit-code -- lab.html wall.svg edges.svg design.svg
(cd .. && python3 -I audit.py && python3 -I replay.py Trade)
echo '09 passed'
