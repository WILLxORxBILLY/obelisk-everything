#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
out=${1:?output directory}
reader=${2:?historical reader}
mkdir -p "$out"
lean Transport.lean
python proof.py "$reader"
python plate.py "$out"
for f in limit.svg limit.png limit.html; do cmp "$f" "$out/$f"; done
echo PASS
