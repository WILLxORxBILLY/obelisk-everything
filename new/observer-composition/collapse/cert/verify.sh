#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
if grep -En '\b(sorry|admit|axiom|native_decide)\b' *.lean; then exit 1; fi
for file in Terms.lean Pad.lean; do
    lean -j2 -DwarningAsError=true "$file"
done
python3 -B ../../boundary/native.py *.obl
python3 -B audit.py
