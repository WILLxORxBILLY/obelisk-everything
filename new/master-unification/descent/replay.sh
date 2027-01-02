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
x="$bin/obelisk-lang"
k="$d/kernel"
lean --version
python3 -c 'import sys,numpy;print(sys.version,numpy.__version__)'
echo 'Rebuilding historical dependencies and native chart'
python3 kernel.py "$k" | diff logs/kernel.log -
python3 native.py "$x" "$k" | diff logs/native.log -
for p in Witness.obl Local_pair.obl Literal_words.obl Derived_bank.obl PortConcordance.obl bank.json receipts.json; do cmp "$k/$p" "data/$p"; done
if test "${FAST:-0}" != 1; then
  python3 cert.py "$k" "$x" | diff logs/cert.log -
  echo 'All five certificate modules passed'
else
  echo 'FAST skips only the five generated certificate modules'
fi
LEAN_PATH="$k" lean -DwarningAsError=true Boundary.lean |diff logs/boundary.log -
lean -DwarningAsError=true Recovery.lean |diff logs/recovery.log -
echo 'Checking spin, frames and reader distance'
python3 orbit.py |diff logs/orbit.log -
python3 spin.py |diff logs/spin.log -
(cd intake; python3 check.py "$x"|diff check.log -; python3 ledger.py|diff ledger.log -)
(cd relative; python3 roots.py "$x"|diff check.log -; python3 census.py|diff census.log -; lean -DwarningAsError=true Quarter.lean|diff lean.log -)
echo 'Checking all charged writer exclusions and paths'
bash source/replay.sh "$bin"
(cd source; python3 synthesize.py |diff synthesize.log -)
g++ -O3 -std=c++17 -Wall -Wextra joint.cpp -o "$d/search"
"$d/search"|diff logs/joint.log -
python3 joint.py "$bin" "$d/joint"|diff logs/program.log -
diff -r data/joint "$d/joint"
echo 'Checking native cyclic correction, four-probe decoder and shortest live words'
python3 logic.py "$x" "$k"|diff logs/logic.log -
for p in Spin.obl Probe.obl Lines.obl logic.json; do cmp "$k/$p" "data/$p"; done
echo 'PASS Master V native, arithmetic, search, adverse controls and Lean components'
echo 'Checking the closing interval, tomography, moments and Lean bounds'
(cd intake; python3 closing.py |diff closing.log -)
python3 tomography.py "$x" "$k"|diff logs/tomography.log -
for p in Corner.obl tomography.json; do cmp "$k/$p" "data/$p"; done
lean -DwarningAsError=true Corner.lean |diff logs/corner.log -
python3 entropy.py |diff logs/entropy.log -
python3 stability.py |diff logs/stability.log -
cp graph.json "$d/graph.json"
cp atlas.html "$d/atlas.html"
python3 assemble.py |diff logs/graph.log -
cmp graph.json "$d/graph.json"
cmp atlas.html "$d/atlas.html"
echo 'PASS closing additions, generated graph and offline HTML'
