#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
test -x "$B"
test "$B" != '-'
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
lean -j2 -DwarningAsError=true Slice.lean | tee "$d/deps"
test "$(grep -cE "^'(Slice|EchoBits)[.]" "$d/deps")" -eq 10
if grep -Eq 'sorryAx|_native|implemented_by' "$d/deps" Slice.lean;then exit 1;fi
python3 -B panel.py
python3 -B echo.py
echo 'Rank-six native echo and reuse verified, 14 control judgments and 14 reversals.'
