#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
python3 -B certificate.py
d=$(mktemp -d)
lean -j2 -DwarningAsError=true Splice.lean | tee "$d/dep"
test "$(grep -c '^.Splice\.' "$d/dep")" -eq 5
if grep -Eq 'sorryAx|_native' "$d/dep"; then exit 1; fi
python3 -B splice.py
