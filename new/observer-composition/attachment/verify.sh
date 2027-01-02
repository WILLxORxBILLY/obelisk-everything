#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
bash core.sh |tee "$d/core.log"
python3 -B build.py
FIGDIR="$d" python3 -B render.py
FIGDIR="$d" bash anonymous/visual.sh
python3 -B - "$d" <<'PY'
from pypdf import PdfReader
import sys
def texts(path,n):
    pages=PdfReader(path).pages
    assert len(pages)==n
    return [''.join(page.extract_text().split()) for page in pages]
assert texts(sys.argv[1]+'/plates.pdf',7)==texts('evidence/plates.pdf',7)
assert texts(sys.argv[1]+'/anonymous.pdf',1)==texts('anonymous/plate.pdf',1)
print('Stored and rebuilt plate text verified. Observer 48 replay passed.')
PY
