#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
count=0
for file in Substrate.lean Carrier.lean Semi.lean; do
  if grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' "$file"; then exit 1; fi
  result=$(lean -j2 -DwarningAsError=true "$file") || { printf '%s\n' "$result";exit 1; }
  echo "$file"
  printf '%s\n' "$result"
  n=$(grep -c '^theorem ' "$file")
  test "$(grep -c '^#print axioms ' "$file")" = "$n"
  test "$(grep -c "^'" <<<"$result")" = "$n"
  if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler|implemented_by' <<<"$result"; then exit 1; fi
  count=$((count+n))
done
printf 'Verified %s Lean declarations.\n' "$count"
