#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
while IFS=$'\t' read -r digest commit path; do
    file=$(basename "$path")
    printf '%s  %s\n' "$digest" "$file" | sha256sum --check --quiet -
    if [[ "${CHECK_REFS:-0}" = 1 ]];then git show "$commit:$path" | cmp - "$file";fi
done < pins.tsv
python3 -B panel.py
python3 -B decoder.py

tmp=$(mktemp)
lean -DwarningAsError=true Lie.lean | tee "$tmp"
test "$(grep -c "^'Proposal\." "$tmp")" = 3
if grep -Eq 'sorryAx|implemented_by|_native' "$tmp" Lie.lean; then exit 1; fi
