#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
test "$B" != '-'
d=$(mktemp -d)
lean -j2 -DwarningAsError=true Pair.lean | tee "$d/deps"
test "$(grep -c "^'PairReceiver[.]" "$d/deps")" -eq 6
if grep -Eq 'sorryAx|_native|implemented_by' "$d/deps" Pair.lean;then exit 1;fi
python3 -B search.py
python3 -B prices.py
python3 -B calls.py
python3 -B contact.py
python3 -B full.py
