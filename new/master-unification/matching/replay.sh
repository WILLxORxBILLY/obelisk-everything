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
export GIT_NO_LAZY_FETCH=1
python3 native.py "$x" "$d/issued" |diff logs/native.log -
python3 frames.py "$x" "$d/issued" |diff logs/frames.log -
python3 mask.py "$x" "$d/issued" |diff logs/mask.log -
python3 coefficient.py --folder "$d/issued" |diff logs/budgets.log -
diff -r data "$d/issued"
echo 'PASS 910 reader judgments, twice per polarity, rank closure, directed bounds, tie and dispatch'
python3 controls.py |diff logs/controls.log -
python3 signed.py |diff logs/signed.log -
echo 'PASS signed matrices, correlated attacks, inverses, spread, twirl and adaptive returns'
for t in Matching Wire; do lean -DwarningAsError=true "$t.lean" |diff "logs/$t.log" -; done
echo 'PASS eighteen Lean components'
bash boundary/replay.sh "$x"
bash intake/replay.sh
(cd intake && python3 closing.py |diff closing.log -)
echo 'PASS pinned peer passages, independent examples and both snapshots'
cp graph.json atlas.html "$d/"
python3 -B assemble.py
cmp graph.json "$d/graph.json"
cmp atlas.html "$d/atlas.html"
echo 'Master XI replay passed'
