#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
if test "$#" -eq 0; then
  bash ../native/build.sh "$(git rev-parse --show-toplevel)" "$d/bin"
  x="$d/bin/obelisk-lang"
else
  x=$(realpath "$1")
fi
test -x "$x"
lean --version
python3 -c 'import sys,numpy; print(sys.version,numpy.__version__)'
trap 'rm -rf -- "$d"' EXIT
python3 native.py "$x" "$d/issued" |diff logs/native.log -
python3 masks.py "$x" "$d/issued" |diff logs/masks.log -
diff -r data "$d/issued"
echo 'PASS issued profiles, repair covers, charge words, private products and opposite controls'
python3 controls.py |diff logs/controls.log -
python3 programs.py |diff logs/programs.log -
echo 'PASS signed matrices, all supports, all eight-address laws, complementary programs and attacks'
lean -DwarningAsError=true Return.lean |diff logs/lean.log -
lean -DwarningAsError=true Trials.lean |diff logs/trials.log -
echo 'PASS nine Lean return components and five integer calibration certificates'
(cd intake && python3 closing.py |diff closing.log -)
for stage in intake audit finite;do bash "$stage/replay.sh" "$x";done
echo 'PASS two branch snapshots, selected passages and residual access'
cp graph.json atlas.html "$d/"
python3 -B assemble.py
cmp graph.json "$d/graph.json"
cmp atlas.html "$d/atlas.html"
echo 'Master IX replay passed'
