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
set -x
# Reproduce the actual positive production tree before using the search graph.
(cd ../routed; python3 discover.py "$bin" "$d/production" | diff logs/discovery.log -; cmp generated/Panel.obl "$d/production/Panel.obl"; cmp generated/lift.json "$d/production/lift.json")
lean -DwarningAsError=true Proof.lean | diff logs/lean.log -
python3 build.py "$bin/obelisk-lang" "$d/rebuilt" | diff logs/build.log -
diff -r data "$d/rebuilt"
python3 code.py "$bin/obelisk-lang" "$d/protected" | diff logs/code.log -
diff -r protected "$d/protected"
(cd history; lean -DwarningAsError=true Audit.lean | diff lean.log -; python3 replay.py "$bin/obelisk-lang" | diff replay.log -)
(cd return; python3 check.py "$bin/obelisk-lang" | diff check.log -)
(cd scale; python3 check.py | diff check.log -)
(cd late; python3 check.py | diff check.log -)
set +x
echo 'PASS Master III • production, search, feedback, recorder, return, detector, history, Lean'
