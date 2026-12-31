#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
python3 -B lift.py
d=$(lean -j2 -DwarningAsError=true Access.lean)
printf '%s\n' "$d"
test "$(grep -c "^'Access\." <<<"$d")" = 6
if grep -Eq 'sorryAx|_native|implemented_by' <<<"$d"; then exit 1;fi
