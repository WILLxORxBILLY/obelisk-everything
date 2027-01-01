#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
python3 -c 'import importlib.metadata as m; assert __debug__; print(*(k+" "+m.version(k) for k in ("cadquery","playwright","PyMuPDF")))'
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
g++ --version | sed -n '1p'
"${CHROMIUM:-chromium}" --version
cp *.py *.cpp lab.html tapes.json samples.json Cold.lean "$tmp"
if [[ -e ../continuation/relation.py ]]; then cmp parent.py ../continuation/relation.py; fi
mkdir "$tmp"/{data,native,plates}
(
 cd "$tmp"
 lean Cold.lean
 g++ -std=c++17 -fsyntax-only search.cpp
 g++ -std=c++17 -fsyntax-only sparse.cpp
 python3 verify.py
 python3 repair.py
 python3 cold.py
 python3 native.py
 python3 cad.py
 python3 render.py
)
python3 cad.py plates/Reading-60.step
diff -qr "$tmp/native" native
diff -qr "$tmp/data" data
cmp index.html "$tmp/index.html"
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Cold-start.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==6
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text()
        assert x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'Matched native files, data, offline lab, plate text and every rendered page. All checks exited zero.'
