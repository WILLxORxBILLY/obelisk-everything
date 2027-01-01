#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
python3 -B phase.py
result=$(lean -j2 -DwarningAsError=true Square.lean)
printf '%s\n' "$result"
test "$(grep -c "^'Corner\\." <<<"$result")" = 9
if grep -Eq 'sorryAx|_native|implemented_by' <<<"$result";then exit 1;fi
