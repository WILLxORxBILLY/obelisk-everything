#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
bash core.sh |tee "$d/core.log"
python3 -B build.py
FIGDIR="$d" python3 -B render.py
python3 -B - "$d" <<'PY'
from pypdf import PdfReader
import sys
def texts(path,n):
    pages=PdfReader(path).pages
    assert len(pages)==n
    return [''.join(page.extract_text().split()) for page in pages]
assert texts(sys.argv[1]+'/plates.pdf',10)==texts('evidence/plates.pdf',10)
print('Stored and rebuilt plate text verified. Observer 53 replay passed.')
PY
