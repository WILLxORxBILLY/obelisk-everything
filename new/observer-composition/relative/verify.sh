#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
snap=$(sha256sum index.html)
python3 -B - <<'PYTHON'
from zipfile import ZipFile
from hashlib import sha256
import json
with ZipFile('complete-native.zip') as z:
    assert sorted(z.namelist())==['EComplete.obl','UComplete.obl']
    for bank,data in json.load(open('complete.json')).items():
        program=z.read(bank+'Complete.obl')
        assert len(program)==data['size'] and sha256(program).hexdigest()==data['source']
print('Both archived programs verified.')
PYTHON
bash core.sh
python3 -B build.py
sha256sum --check --quiet <<<"$snap"
FIGDIR="$d" python3 -B render.py
python3 -B - "$d" <<'PY'
from pypdf import PdfReader
import sys
def texts(path):
    pages=PdfReader(path+'/plates.pdf').pages
    assert len(pages)==8
    return [''.join(page.extract_text().split()) for page in pages]
assert texts(sys.argv[1])==texts('evidence')
print('Stored and rebuilt plate text verified. Observer 47 replay passed.')
PY
