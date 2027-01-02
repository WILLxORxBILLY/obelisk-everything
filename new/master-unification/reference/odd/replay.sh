#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 -B replay.py "$x" "$d/data" | diff replay.log -
diff -r data "$d/data"
python3 -B phase.py | diff phase.log -
lean -DwarningAsError=true Fold.lean | diff lean.log -
echo 'PASS odd decoder, native inverse, signed phase, parity controls and Lean'
