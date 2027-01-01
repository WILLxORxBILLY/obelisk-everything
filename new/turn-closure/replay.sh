#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
python3 -c 'import importlib.metadata as m; assert __debug__; print(*(k+" "+m.version(k)for k in ("cadquery","playwright","PyMuPDF")))'
"${CHROMIUM:-chromium}" --version
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
cp *.py lab.html inputs.json Closure.lean "$tmp"
cmp inputs.json ../forced-joins/inputs.json
mkdir "$tmp"/{data,native,plates}
(
 cd "$tmp"
 lean Closure.lean
 python3 words.py
 python3 histories.py
 python3 native.py
 python3 resident.py
 python3 audit.py
 python3 cad.py
 python3 render.py
)
python3 cad.py plates/Projection.step
python3 typeset.py --check
diff -qr "$tmp/native" native
diff -qr "$tmp/data" data
cmp index.html "$tmp/index.html"
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Atlas.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==9
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text()
        assert x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'Matched native files, data, offline lab, plate text and every rendered page. All checks exited zero.'
