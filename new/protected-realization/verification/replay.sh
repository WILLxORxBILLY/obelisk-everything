#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
out=${1:?destination}
reader=${2:?historical reader}
lean Evidence.lean
python check.py "$reader" "$out"
python view.py "$out"
for f in Counters.obl Reject.obl boundary.svg boundary.png explorer.html; do cmp "$f" "$out/$f"; done
echo PASS
