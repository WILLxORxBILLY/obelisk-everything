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
bash intake/replay.sh "$x"
python3 closing.py |diff logs/closing.log -
echo 'PASS 102 closing heads and exact branch intervals'
python3 issue.py "$x" "$d/banks" | diff logs/issue.log -
python3 certify.py "$d/banks" | diff logs/certify.log -
python3 annulus.py "$x" "$d/banks" | diff logs/annulus.log -
python3 binary.py "$x" "$d/banks" | diff logs/binary.log -
diff -r data "$d/banks"
echo 'PASS 485 native judgments, 510 omitted frame menus per chart, 417199 fixed subspaces, annulus'
lean -DwarningAsError=true Joint.lean | diff logs/lean.log -
python3 batch.py |diff logs/batch.log -
python3 batch.py examples.csv 8 0 | diff logs/example.json -
echo 'PASS 17 local Lean components, integer retention, exact hypergeometric inversion'
bash activity/replay.sh "$x"
bash operator/replay.sh "$x"
python3 - <<'PY'
from pathlib import Path
import json
for f,n in [('data/receipts',361),('data/binary-receipts',77),('data/annulus-receipts',47),('activity/data/receipts',124)]:
    assert sum(a[0] for k,a in json.loads(Path(f+'.json').read_text()).items() if not k.endswith('-opposite'))==n
assert sum(len(Path(f).read_text().split('#print axioms '))-1 for f in Path('.').rglob('*.lean'))==36
PY
cp atlas.html graph.json "$d/"
python3 -B assemble.py
cmp "$d/graph.json" graph.json
cmp "$d/atlas.html" atlas.html
echo 'Master XIII PASS • 747 native judgments including reissues twice per polarity, 36 Lean components'
