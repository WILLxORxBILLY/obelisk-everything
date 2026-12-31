#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
d=$(mktemp -d)
cp panel.json "$d/original"
python3 -B check.py
cmp "$d/original" panel.json
lean -j2 -DwarningAsError=true Progress.lean |tee "$d/log"
if grep -q 'sorryAx' "$d/log"; then exit 1; fi
python3 -B native.py
