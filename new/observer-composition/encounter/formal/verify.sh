#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
for file in Cycle.lean Diamond.lean; do
if grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' "$file"; then exit 1;fi
result=$(lean -j2 -DwarningAsError=true "$file") || { echo "$result";exit 1; }
echo "$result"
n=$(grep -c '^theorem ' "$file")
test "$(grep -c '^#print axioms ' "$file")" = "$n"
test "$(grep -c "^'" <<<"$result")" = "$n"
if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler' <<<"$result"; then exit 1;fi
echo "Checked $n Lean declarations."
done
