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
python3 native.py "$x" "$d/issued" |diff logs/native.log -
python3 yield.py "$x" "$d/issued" |diff logs/yield.log -
for f in data/*;do cmp "$f" "$d/issued/${f##*/}";done
echo 'PASS native trajectory, forcing, signed production, opposite judgments, generated artifacts'
python3 controls.py |diff logs/controls.log -
echo 'PASS exact instruments, scores and adverse controls'
lean -DwarningAsError=true Sensor.lean |diff logs/sensor.log -
lean -DwarningAsError=true Gap.lean |diff logs/gap.log -
echo 'PASS sensor and mixing Lean components'
(cd intake && python3 closing.py |diff closing.log -)
for stage in intake horizon sign;do bash "$stage/replay.sh" "$x";done
echo 'Master VIII replay passed'
