#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
python3 -c 'import importlib.metadata as m; assert __debug__; print(*(k+" "+m.version(k) for k in ("numpy","playwright","PyMuPDF")))'
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
cp relation.py native.py horizon.py routing.py test.py render.py Lineage.obl lab.html paths-3301.json Continuation.lean "$tmp"
if [[ -e ../source-continuity/data/paths.json ]]; then cmp paths-3301.json ../source-continuity/data/paths.json; fi
mkdir "$tmp"/{data,native,plates}
(
 cd "$tmp"
 lean Continuation.lean
 python3 relation.py
 python3 native.py
 python3 routing.py
 python3 test.py
 python3 horizon.py
 python3 render.py
)
diff -qr "$tmp/native" native
diff -qr "$tmp/data" data
cmp index.html "$tmp/index.html"
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Field-notes.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==6
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text()
        assert x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'Matched native files, data, offline lab, plate text and every rendered page. All checks exited zero.'
