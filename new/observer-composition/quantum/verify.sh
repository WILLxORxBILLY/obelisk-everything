#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
snap=$(sha256sum index.html)
bash core.sh
python3 -B calibrate.py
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
print('Stored and rebuilt plate text verified. Observer 46 replay passed.')
PY
