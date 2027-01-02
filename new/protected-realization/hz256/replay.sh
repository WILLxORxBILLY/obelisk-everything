#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
dest=${1:?output directory}
reader=${2:?historical reader}
lean Drift.lean
python verify.py "$reader" "$dest"
python plate.py "$dest"
for f in Schedule.obl Rejected.obl plan.json schedule.svg schedule.png bounds.html;do cmp "$f" "$dest/$f";done
echo 'PASS | prospective protocol only | no jobs'
