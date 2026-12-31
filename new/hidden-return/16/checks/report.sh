#!/bin/sh
set -eu
export SOURCE_DATE_EPOCH=1798588800
python3 checks/print.py "$1"
pandoc --from=markdown+tex_math_dollars --standalone -V documentclass=article \
   -V 'geometry:margin=22mm' -V fontsize=11pt -V papersize=a4 \
   -V 'mainfont:Latin Modern Roman' -V 'sansfont:Latin Modern Sans' \
   -V 'colorlinks=true' -V 'urlcolor:teal' -V 'linkcolor:teal' \
   -V 'header-includes:\usepackage{needspace}\usepackage{microtype}\setlength{\emergencystretch}{4em}\usepackage{float}\floatplacement{figure}{H}' \
   --pdf-engine=xelatex "$1/print.md" -o Report-16.pdf
# XeLaTeX writes a varying identifier in the PDF trailer. Keep field lengths
# and byte offsets fixed, deriving both entries from the rest of the document.
python3 - <<'PY'
import hashlib,re
from pathlib import Path
p=Path('Report-16.pdf')
b=p.read_bytes()
pat=rb'/ID\[<[0-9a-f]{32}><[0-9a-f]{32}>\]'
if re.search(pat,b):
    ident=hashlib.sha256(re.sub(pat,b'',b)).hexdigest()[:32].encode()
    new,n=re.subn(pat,b'/ID[<'+ident+b'><'+ident+b'>]',b)
    assert n==1 and len(new)==len(b)
    p.write_bytes(new)
PY
