#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute interpreter path required}"
if [[ ${1:-} != quick ]]; then
  tmp=$(mktemp)
  trap 'rm -f "$tmp"' EXIT
  bash compute.sh > "$tmp" 2>&1
  diff -u counts.txt "$tmp"
fi
python check.py
lean --trust=0 -DwarningAsError=true Diversity.lean
cat counts.txt
