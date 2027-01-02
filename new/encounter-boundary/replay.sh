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
mkdir "$tmp/plates" "$tmp/evidence" "$tmp/native"
cp *.py Boundary.lean lab.html "$tmp"
src=$PWD
(
 cd "$tmp"
 lean Boundary.lean >lean.log &
 lp=$!
 python3 classify.py
 python3 atlas.py
 python3 parse.py
 python3 cad.py "$src/plates/Boundary.step"
 python3 audit.py >audit.log &
 ap=$!
 python3 native.py >native.log &
 np=$!
 python3 render.py >vis.log &
 vp=$!
 python3 "$src/typeset.py" --check
 wait "$lp" || { cat lean.log; exit 1; }
 cat lean.log
 if grep -E 'sorryAx|warning:|error:|_native\.' lean.log; then exit 1; fi
 wait "$ap"; cat audit.log
 wait "$np"; cat native.log
 wait "$vp"; cat vis.log
)
diff -qr native "$tmp/native"
for f in evidence/*.json index.html plates/*.svg;do cmp "$f" "$tmp/$f";done
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Atlas.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==6
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text() and x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'PASS. Signed boundary witnesses and STEP, exhaustive controls, Lean, Rust, regenerated SVG, offline lab and matching PDF renders.'
