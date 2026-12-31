#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
if grep -En '\b(sorry|admit|axiom|native_decide)\b' Ten.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Ten.lean
python3 -B route.py
python3 -B audit.py
python3 -B encoded.py
python3 -B ../../boundary/native.py Ten.obl Encoded.obl
python3 -B native.py
