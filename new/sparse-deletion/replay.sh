#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute interpreter path required}"
export PYTHONDONTWRITEBYTECODE=1
if [[ ${1:-} != quick ]]; then
  tmp=$(mktemp)
  bash compute.sh > "$tmp" 2>&1
  diff -u counts.txt "$tmp"
fi
python witness.py
lean --trust=0 -DwarningAsError=true Sparse.lean
cat counts.txt
