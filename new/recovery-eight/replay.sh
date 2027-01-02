#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute interpreter path}"
export PYTHONDONTWRITEBYTECODE=1
python audit.py
python deletion.py
lean --trust=0 -DwarningAsError=true Flow.lean
lean --trust=0 -DwarningAsError=true Capacity.lean
lean --trust=0 -DwarningAsError=true ../phase-orbits/Orbit.lean
if [[ ${1:-} != quick ]]; then
  tmp=$(mktemp)
  bash compute.sh > "$tmp"
  diff -u counts.txt "$tmp"
fi
cat counts.txt
python plot.py
