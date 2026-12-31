#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
if grep -En '\b(sorry|admit|axiom|native_decide)\b' Partial.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Partial.lean
python3 -B ../../boundary/native.py Turn.obl
python3 -B audit.py
