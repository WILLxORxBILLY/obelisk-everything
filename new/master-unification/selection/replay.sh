#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 GIT_NO_LAZY_FETCH=1 GIT_NO_REPLACE_OBJECTS=1
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
if test "$#" -eq 0; then
  bash ../native/build.sh "$(git rev-parse --show-toplevel)" "$d/bin"
  x="$d/bin/obelisk-lang"
else
  x=$(realpath "$1")
fi
test -x "$x"
sha256sum "$x" |cut -d' ' -f1
python3 -c 'import sys,numpy,sympy; print(sys.version,numpy.__version__,sympy.__version__)'
lean --version
bash intake/replay.sh
(cd intake && python3 closing.py |diff closing.log -)
(cd intake && python3 release.py |diff release.log -)
echo 'PASS three source snapshots and selected peer checks'
python3 stock.py "$x" "$d/issued" |diff logs/stock.log -
python3 sweep.py "$d/issued" |diff logs/sweep.log -
python3 meter.py "$x" "$d/issued" |diff logs/meter.log -
echo 'PASS matched lifts, 4480 paired scalar words and all meter schedules'
bash parity/replay.sh "$x"
python3 privacy.py "$x" "$d/issued" |diff logs/privacy.log -
python3 joined.py "$x" "$d/issued" |diff logs/joined.log -
python3 probe.py "$x" "$d/issued" |diff logs/probe.log -
python3 panels.py "$x" "$d/issued" |diff logs/panels.log -
echo 'PASS panel synthesis and 2304 reversible schedules across every omitted frame and both charts'
python3 loop.py "$x" "$d/issued" |diff logs/loop.log -
echo 'PASS 72900 boundary pairs per chart and 128 actual-event traces'
diff -r data "$d/issued"
python3 - <<'PY'
import json,glob
n=sum(x[0] for path in glob.glob('data/*receipts.json') for x in json.load(open(path)).values() if not x[1])
assert n==833
print('PASS',n+88,'native judgments including reissues, twice per polarity and exact regenerated banks')
PY
bash product/replay.sh
lean -DwarningAsError=true parity/Parity.lean |diff parity/lean.log -
lean -DwarningAsError=true Dispatch.lean |diff logs/Dispatch.log -
echo 'PASS 26 Lean components including seven product, four parity and fifteen dispatch lemmas'
cp graph.json atlas.html "$d/"
python3 assemble.py
cmp graph.json "$d/graph.json"
cmp atlas.html "$d/atlas.html"
echo 'Master XII replay passed'
