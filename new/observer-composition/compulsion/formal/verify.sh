#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
for file in Price.lean Radial.lean Transport.lean Ternary.lean; do
    if grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' "$file"; then exit 1; fi
    result=$(lean -j2 -DwarningAsError=true "$file") || { printf '%s\n' "$result"; exit 1; }
    echo "$file"
    printf '%s\n' "$result"
    count=$(grep -c '^theorem ' "$file")
    test "$(grep -c '^#print axioms ' "$file")" = "$count"
    test "$(grep -c "^'" <<<"$result")" = "$count"
    if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler|implemented_by' <<<"$result"; then exit 1; fi
    printf 'Verified %s Lean declarations.\n' "$count"
done
