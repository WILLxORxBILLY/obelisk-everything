#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
cp ../../encounter/formal/Cycle.lean Quotient.lean "$d/"
cd "$d"
lean --version
lean -j2 -DwarningAsError=true -o Cycle.olean Cycle.lean >/dev/null
LEAN_PATH="$d" lean -j2 -DwarningAsError=true Quotient.lean | tee answers
! grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' Quotient.lean || exit 1
! grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler' answers || exit 1
test "$(grep -c '^theorem ' Quotient.lean)" = "$(grep -c "^'" answers)"
