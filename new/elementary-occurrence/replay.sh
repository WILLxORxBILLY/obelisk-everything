#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
"${CHROMIUM:-chromium}" --version
python3 -c "import importlib.metadata as m;print('Playwright',m.version('playwright'),'PyMuPDF',m.version('PyMuPDF'))"
pandoc --version|sed -n '1p'
xelatex --version|sed -n '1p'
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
src=$PWD
d="$tmp/elementary-occurrence"
mkdir -p "$d"/{native,evidence,plates} "$tmp/encounter-boundary/evidence"
cp ../encounter-boundary/evidence/{parent,integration}.json "$tmp/encounter-boundary/evidence/"
cp *.py Occurrence.lean lab.html "$d/"
cp native/Frozen.obl native/Enact.obl "$d/native"
(
 cd "$d"
 lean Occurrence.lean >lean.log &
 lp=$!
 python3 study.py
 python3 memory.py
 python3 cad.py "$src/plates/Parts.step"
 python3 native.py >native.log &
 np=$!
 python3 render.py >vis.log &
 vp=$!
 python3 "$src/typeset.py" --check
 wait "$lp" || { cat lean.log; exit 1; }
 cat lean.log
 if grep -E 'sorryAx|warning:|error:|_native\.' lean.log; then exit 1; fi
 wait "$np"; cat native.log
 wait "$vp"; cat vis.log
)
diff -qr native "$d/native"
for f in evidence/*.json index.html plates/*.svg;do cmp "$f" "$d/$f";done
python3 - "$d" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Atlas.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==7
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text() and x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'PASS. Native, Lean, partitions, bank closure, movement census, STEP, seven interactive SVG plates and both rendered PDFs.'
