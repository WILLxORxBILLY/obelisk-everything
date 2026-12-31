#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
while IFS=$'\t' read -r file sha commit path; do
  printf '%s  %s\n' "$sha" "$file" | sha256sum --quiet -c -
  if [[ "${CHECK_REFS:-0}" = 1 ]]; then git show "$commit:$path" | cmp - "$file"; fi
done < pins.tsv
echo 'Kernel comparison pins verified.'
log=$(mktemp)
for f in Kernel Plane; do
  lean -j2 -DwarningAsError=true "$f.lean"
done | tee "$log"
test "$(grep -c -E 'depends on axioms|does not depend on any axioms' "$log")" -eq 12
if grep -Eq 'sorryAx|_native|ofReduceBool' "$log"; then exit 1; fi
python3 -B checks.py
python3 -B native.py
