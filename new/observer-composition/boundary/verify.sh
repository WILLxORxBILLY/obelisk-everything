#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of the interpreter built by ../build-native.sh}"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 --version
lean --version
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
mkdir -p evidence
lean -j2 -DwarningAsError=true Seam.lean | tee evidence/seam.log
lean -j2 -DwarningAsError=true Directions.lean | tee evidence/direction-lean.log
lean -j2 -DwarningAsError=true Positive.lean | tee evidence/positive-lean.log
lean -j2 -DwarningAsError=true Summary.lean | tee evidence/summary-lean.log
lean -j2 -DwarningAsError=true Triangle.lean | tee evidence/triangle-lean.log
if grep -q 'sorryAx' evidence/*-lean.log evidence/seam.log; then exit 1; fi
python3 audit.py | tee evidence/audit.log
python3 directions.py | tee evidence/directions.log
python3 positive.py | tee evidence/positive.log
python3 summaries.py | tee evidence/summary.log
python3 triangle.py | tee evidence/triangle.log
python3 native.py One.obl Two.obl Outputs.obl Twice.obl Port.obl | tee evidence/native.log
python3 render.py | tee evidence/browser.log
