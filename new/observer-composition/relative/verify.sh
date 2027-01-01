#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
snap=$(sha256sum index.html seam.html)
python3 -B - <<'PYTHON'
from zipfile import ZipFile
from hashlib import sha256
import json
with ZipFile('complete-native.zip') as z:
    prices=json.load(open('prices.json'))
    assert len(prices)==10 and sorted(z.namelist())==sorted(['EComplete.obl','UComplete.obl']+[k+'.obl' for k in prices])
    for k,data in prices.items():
        program=z.read(k+'.obl')
        assert len(program)==data['size'] and sha256(program).hexdigest()==data['source']
    for bank,data in json.load(open('complete.json')).items():
        program=z.read(bank+'Complete.obl')
        assert len(program)==data['size'] and sha256(program).hexdigest()==data['source']
print('Twelve archived programs verified.')
PYTHON
bash core.sh
python3 -B build.py
python3 -B seam_build.py
sha256sum --check --quiet <<<"$snap"
FIGDIR="$d" python3 -B render.py
FIGDIR="$d" python3 -B seam_render.py
python3 -B - "$d" <<'PY'
from pypdf import PdfReader
import sys
def texts(path,file='plates',num=8):
    pages=PdfReader(path+'/'+file+'.pdf').pages
    assert len(pages)==num
    return [''.join(page.extract_text().split()) for page in pages]
assert texts(sys.argv[1])==texts('evidence')
assert texts(sys.argv[1],'seam',1)==texts('evidence','seam',1)
print('Stored and rebuilt plate text verified. Observer 47 replay passed.')
PY
