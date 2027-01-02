#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
if test "$#" -eq 0; then
  bin="$d/bin"
  bash ../native/build.sh "$(git rev-parse --show-toplevel)" "$bin"
else
  bin=$(cd "$1" && pwd)
fi
python3 -c 'import sys,numpy,sympy;print(sys.version,numpy.__version__,sympy.__version__)'
lean --version
git --version
g++ --version | head -1
set -x
bash ../recorder/replay.sh "$bin"
lean -DwarningAsError=true Shared.lean | diff logs/lean.log -
python3 native.py "$bin/obelisk-lang" "$d/master" | diff logs/native.log -
for path in "$d"/master/*; do cmp "$path" "data/$(basename "$path")"; done
python3 orbits.py | diff data/orbits.csv -
python3 joint.py | diff logs/joint.log -
python3 forward.py --search | diff logs/synthesis.log -
python3 forward.py | diff logs/forward.log -
python3 orientation.py | diff logs/orientation.log -
(cd peers; python3 check.py "$bin/obelisk-lang" | diff check.log -; lean -DwarningAsError=true Mark.lean | diff lean.log -)
(cd fusion; python3 check.py | diff check.log -; lean -DwarningAsError=true Fusion.lean | diff lean.log -)
(cd tomography; python3 check.py | diff check.log -)
(cd closing; python3 check.py | diff check.log -)
set +x
echo 'PASS Master IV • signed machine, transported reference, anomaly, orientation, fusion, tomography, native and Lean'
