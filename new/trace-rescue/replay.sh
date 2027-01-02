#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?absolute interpreter path}"
python sibling.py | tee sibling.txt
lean --trust=0 -DwarningAsError=true Rescue.lean
lean --trust=0 -DwarningAsError=true ../phase-orbits/Orbit.lean
if [[ ${1:-} != quick ]]; then
  tmp=$(mktemp)
  bash compute.sh > "$tmp"
  diff -u counts.txt "$tmp"
fi
cat counts.txt
python plot.py
