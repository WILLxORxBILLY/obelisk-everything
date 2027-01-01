#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
test "$(grep -c '^#print axioms Aperture45[.]' Recombine.lean)" = "$(grep -c '^theorem ' Recombine.lean)"
result=$(lean -j2 -DwarningAsError=true Recombine.lean)
printf '%s\n' "$result"
test "$(grep -c "^'Aperture45[.]" <<<"$result")" = "$(grep -c '^theorem ' Recombine.lean)"
if grep -Eq 'sorryAx|_native|implemented_by|ofReduceBool|trustCompiler' <<<"$result";then exit 1;fi
if grep -Eq 'native_decide|sorry|^axiom |^unsafe ' Recombine.lean;then exit 1;fi
echo "$(grep -c '^theorem ' Recombine.lean) recombination declarations checked."
python3 -B -X utf8 check.py
