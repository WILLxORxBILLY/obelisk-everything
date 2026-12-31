#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
python3 -B packet.py
python3 -B window.py
python3 -B extra.py
python3 -B adapter.py
out=$(lean -j2 -DwarningAsError=true Receipt.lean)
printf '%s\n' "$out"
test "$(grep -c "^'Packet\." <<<"$out")" -eq 9
if grep -Eq 'sorryAx|_native|implemented_by' <<<"$out"; then exit 1; fi
