#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
if grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' Cycle.lean; then exit 1;fi
result=$(lean -j2 -DwarningAsError=true Cycle.lean) || { echo "$result";exit 1; }
echo "$result"
n=$(grep -c '^theorem ' Cycle.lean)
test "$(grep -c '^#print axioms ' Cycle.lean)" = "$n"
test "$(grep -c "^'" <<<"$result")" = "$n"
if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler' <<<"$result"; then exit 1;fi
echo "Checked $n Lean declarations."
