#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
t=$(mktemp -d)
lean -j2 -DwarningAsError=true Geometry.lean |tee "$t/check"
if grep -qE 'sorryAx|_native' "$t/check"; then exit 1; fi
python3 -B check.py
