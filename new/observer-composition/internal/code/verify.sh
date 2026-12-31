#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
for f in Width.lean Chart.lean Concrete.lean;do lean -j2 -DwarningAsError=true "$f";done
python3 -B build.py
python3 -B lift.py
python3 -B audit.py
python3 -B machine.py
python3 -B loop.py
python3 -B ../../boundary/native.py Loop.obl
