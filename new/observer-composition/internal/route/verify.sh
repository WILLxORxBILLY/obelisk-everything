#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Switch.lean; then exit 1;fi
lean -j2 -DwarningAsError=true Switch.lean
python3 -B check.py
python3 -B native.py
python3 -B ../../boundary/native.py Roles0.obl Roles1.obl
