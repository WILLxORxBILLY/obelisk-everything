#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
python3 -B check.py
dep=$(lean -DwarningAsError=true Split.lean)
printf '%s\n' "$dep"
test "$(grep -c "^'" <<<"$dep")" = 12
if grep -Eq 'sorryAx|implemented_by|_native' <<<"$dep"; then exit 1; fi
