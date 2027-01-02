#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[[ "$B" == /* && -x "$B" ]]
export PYTHONDONTWRITEBYTECODE=1
python3 --version
lean --version
g++ --version |head -1
python3 -c 'import importlib.metadata as m;assert __debug__;print(*(k+" "+m.version(k)for k in ("cadquery","playwright","PyMuPDF")))'
"${CHROMIUM:-chromium}" --version
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
mkdir "$tmp/native" "$tmp/evidence" "$tmp/plates"
cp -r *.py peer lab.html shortest.cpp Threshold.lean "$tmp"
(
 cd "$tmp"
 lean Threshold.lean > lean.log &
 pid=$!
 python3 machine.py
 python3 price.py
 python3 controller.py
 python3 atlas.py
 g++ -std=c++17 -Wall -Wextra -O3 shortest.cpp -o search
 ./search |tee evidence/shortest.txt
 python3 signed.py
 python3 native.py
 python3 cad.py
 python3 render.py
 wait "$pid" || { cat lean.log;exit 1; }
 cat lean.log
 if grep -E 'sorryAx|warning:|error:|_native\.' lean.log;then exit 1;fi
)
diff -qr native "$tmp/native"
for f in "$tmp"/evidence/*;do cmp "$f" "evidence/$(basename "$f")";done
cmp index.html "$tmp/index.html"
for f in plates/*.svg;do cmp "$f" "$tmp/$f";done
python3 cad.py plates/Path.step
python3 typeset.py --check
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Atlas.pdf')
with fitz.open(p)as a,fitz.open(Path(sys.argv[1])/p)as b:
    assert len(a)==len(b)==7
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text()and x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'Passed exact checks, negative controls, native, Lean, regenerated code and data, SVG, browser, STEP readback and both PDF renders.'
