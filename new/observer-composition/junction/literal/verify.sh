#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
if grep -En '\b(sorry|admit|axiom|native_decide)\b' Literal.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Literal.lean
python3 -B audit.py
python3 -B ../../boundary/native.py Literal.obl
