#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
while IFS=$'\t' read -r file sha commit path; do
    printf '%s  %s\n' "$sha" "$file" | sha256sum --quiet -c -
    if [[ "${CHECK_REFS:-0}" == 1 ]]; then git show "$commit:$path" | cmp - "$file"; fi
done < pins.tsv
python3 -B check.py
python3 -B native.py
table="$(mktemp)"
lean -j2 -DwarningAsError=true Aperture.lean | tee "$table"
test "$(grep -c '^.Aperture\.' "$table")" -eq 7
if grep -E 'sorryAx|_native|implemented_by' "$table" Aperture.lean; then exit 1; fi
