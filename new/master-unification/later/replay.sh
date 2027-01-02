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
export OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 OMP_NUM_THREADS=1
python3 -B intake.py | diff logs/open.log -
python3 -B closing.py | diff logs/closing.log -
echo 'PASS branch intervals at 107 and 108 heads'
python3 -B native.py "$x" "$d/data" | diff logs/native.log -
python3 -B check.py "$d/data" | diff logs/check.log -
python3 -B compose.py "$d/data" | diff logs/compose.log -
python3 -B coherence.py "$d/data" | diff logs/coherence.log -
diff -r data "$d/data"
echo 'PASS 459 native judgments including reissues twice each polarity, future closure and exact controls'
lean -DwarningAsError=true Return.lean |diff logs/lean.log -
python3 -B - <<'PY'
import json
from pathlib import Path
assert __debug__
assert sum(a[0] for n,a in json.load(open('data/receipts.json')).items() if not n.endswith('-opposite'))==459
assert Path('Return.lean').read_text().count('#print axioms ')==9
assert 'sorry' not in Path('logs/lean.log').read_text()
PY
echo 'PASS nine Lean components, no placeholders'
cp graph.json atlas.html PEERS.md "$d/"
python3 -B assemble.py
for f in graph.json atlas.html PEERS.md; do cmp "$d/$f" "$f"; done
echo 'Master XIV PASS'
