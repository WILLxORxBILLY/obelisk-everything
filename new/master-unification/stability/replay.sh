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
python3 balance.py "$x" "$d/issued" |diff logs/balance.log -
python3 power.py "$x" "$d/issued" |diff logs/power.log -
diff -r data "$d/issued"
echo 'PASS rank misses, private shifts, signed words, positive and opposite judgments'
python3 rate.py |diff logs/rate.log -
python3 controls.py |diff logs/controls.log -
echo 'PASS directed rational bounds, signed effects, pulse controls, kernels and asymptotics'
lean -DwarningAsError=true Rate.lean |diff logs/lean.log -
lean -DwarningAsError=true Guard.lean |diff logs/guard.log -
lean -DwarningAsError=true Power.lean |diff logs/power-lean.log -
echo 'PASS seventeen rate, guard and critical power components'
(cd intake && GIT_NO_LAZY_FETCH=1 python3 closing.py |diff closing.log -)
for stage in intake calibration sharp;do bash "$stage/replay.sh" "$x";done
echo 'PASS both fetch intervals and pinned passages'
cp graph.json atlas.html "$d/"
python3 -B assemble.py
cmp graph.json "$d/graph.json"
cmp atlas.html "$d/atlas.html"
echo 'Master X replay passed'
