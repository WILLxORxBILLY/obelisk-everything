#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
lean -j2 -DwarningAsError=true Recycling.lean
expected=$(mktemp)
cp results.json "$expected"
python3 -B recycle.py
cmp "$expected" results.json
