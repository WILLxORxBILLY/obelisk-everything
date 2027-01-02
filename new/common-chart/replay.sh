#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
"${CHROMIUM:-chromium}" --version
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
mkdir "$tmp/plates" "$tmp/evidence" "$tmp/native"
cp *.py Cut.lean lab.html "$tmp"
src=$PWD
(
 cd "$tmp"
 lean Cut.lean >lean.log
 cat lean.log
 if grep -E 'sorryAx|warning:|error:|_native\.' lean.log; then exit 1; fi
 python3 test.py "$src/../cascade-price/peer/charts.csv"
 python3 moving.py
 python3 native.py
 python3 sweep.py >sweep.log &
 pid=$!
 python3 render.py
 python3 "$src/typeset.py" --check
 wait "$pid"
 cat sweep.log
)
diff -qr native "$tmp/native"
for f in evidence/*.json index.html plates/*.svg;do cmp "$f" "$tmp/$f";done
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Atlas.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==4
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text() and x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'PASS. Exhaustion, negative controls, Rust sweep, Lean, native sources, SVG, interactive lab and PDF renders.'
