#!/bin/sh
set -eu
export SOURCE_DATE_EPOCH=1798588800
python3 checks/print.py "$1"
pandoc --from=markdown+tex_math_dollars --standalone -V documentclass=article \
   -V 'geometry:margin=25mm' -V fontsize=12pt -V papersize=a4 \
   -V 'mainfont:Latin Modern Roman' -V 'sansfont:Latin Modern Sans' \
   -V 'colorlinks=true' -V 'urlcolor:teal' -V 'linkcolor:teal' \
   -V 'header-includes:\usepackage{needspace}\usepackage{fancyhdr}\pagestyle{fancy}\fancyhf{}\setlength{\headheight}{16pt}\fancyhead[L]{\sffamily\small\color{teal}OBELISK \quad / \quad HIDDEN RETURN}\fancyhead[R]{\sffamily\small RESEARCH 33}\fancyfoot[R]{\sffamily\small\thepage}\linespread{1.06}\selectfont\usepackage{microtype}\setlength{\emergencystretch}{4em}\usepackage{float}\floatplacement{figure}{H}' \
   --pdf-engine=xelatex "$1/print.md" -o Report-33.pdf
# This XeLaTeX build writes two variable IDs as literal or hex strings in the
# final cross-reference dictionary. Replace both after the last object offset.
python3 - <<'PY'
import hashlib,re
from pathlib import Path
p=Path('Report-33.pdf')
b=p.read_bytes()
pos=int(re.search(rb'startxref\s+(\d+)\s+%%EOF\s*$',b)[1])
first=b.index(b'/Type/XRef/ID[',pos)+len(b'/Type/XRef')
last=b.index(b']/Root',first)+1
assert first-pos < 100 and last-first < 200 and last<b.index(b'stream',pos)
ident=hashlib.sha256(b[:first]+b[last:]).hexdigest()[:32].encode()
p.write_bytes(b[:first]+b'/ID[<'+ident+b'><'+ident+b'>]'+b[last:])
PY
