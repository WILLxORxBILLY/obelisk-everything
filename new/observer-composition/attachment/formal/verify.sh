#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
f=Transition.lean
if grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' "$f"; then exit 1; fi
result=$(lean -j2 -DwarningAsError=true "$f") || { printf '%s\n' "$result"; exit 1; }
echo "$f"
printf '%s\n' "$result"
count=$(grep -c '^theorem ' "$f")
test "$(grep -c '^#print axioms ' "$f")" = "$count"
test "$(grep -c "^'" <<<"$result")" = "$count"
if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler|implemented_by' <<<"$result"; then exit 1; fi
printf 'Verified %s Lean declarations.\n' "$count"
