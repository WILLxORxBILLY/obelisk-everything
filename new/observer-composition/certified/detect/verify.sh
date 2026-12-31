#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
python3 -B verify.py
deps="$(lean -DwarningAsError=true Fibre.lean)"
printf '%s\n' "$deps"
test "$(grep -Ec "^'(Curvature|Core)\." <<<"$deps")" = 7
if grep -Eq 'sorryAx|_native|implemented_by' <<<"$deps"; then exit 1; fi
