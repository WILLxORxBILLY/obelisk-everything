#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[[ "$B" == /* && -x "$B" ]]
export PYTHONDONTWRITEBYTECODE=1
python3 --version
lean --version
python3 -c 'import importlib.metadata as m;assert __debug__;print(*(k+" "+m.version(k)for k in ("cadquery","playwright","PyMuPDF")))'
"${CHROMIUM:-chromium}" --version
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
mkdir "$tmp/native" "$tmp/evidence" "$tmp/plates"
cp *.py Kernel.lean.src lab.html witness.json "$tmp"
(
 cd "$tmp"
 python3 formal.py
 lean Descent.lean > lean.log &
 pid=$!
 python3 core.py
 python3 compiler.py
 python3 native.py
 python3 install.py
 python3 coherent.py
 python3 route.py
 python3 cad.py
 python3 render.py
 wait "$pid" || { cat lean.log;exit 1; }
 cat lean.log
 ! grep -E 'sorryAx|warning:|error:' lean.log
)
test "$(git hash-object peer/petersen.py)" == cffc6e2af52d897edf42e0a5c99e12b5b5bce3b8
python3 peer/petersen.py
cmp Descent.lean "$tmp/Descent.lean"
diff -qr native "$tmp/native"
for f in "$tmp"/evidence/*.json;do cmp "$f" "evidence/$(basename "$f")";done
cmp index.html "$tmp/index.html"
python3 cad.py plates/Program.step
python3 typeset.py --check
python3 - "$tmp" <<'PY'
import fitz,sys
from pathlib import Path
p=Path('plates/Atlas.pdf')
with fitz.open(p) as a,fitz.open(Path(sys.argv[1])/p) as b:
    assert len(a)==len(b)==8
    for x,y in zip(a,b):
        assert x.get_text()==y.get_text() and x.get_pixmap().samples==y.get_pixmap().samples
PY
echo 'Interpreter, exact arithmetic, Lean kernel, independent v6 control, regenerated data, SVG and browser tests, STEP decode, proof and plate renders passed.'
