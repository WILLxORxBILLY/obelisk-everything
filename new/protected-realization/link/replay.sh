#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
out=${1:?output directory}
reader=${2:?historical reader}
mkdir -p "$out"
lean Link.lean
python verify.py "$reader"
python compile_link.py "$out"
python plate.py "$out"
for f in dispatch.json link.svg link.png panel.html; do cmp "$f" "$out/$f"; done
echo PASS
