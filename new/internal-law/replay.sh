#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
"${CHROMIUM:-chromium}" --version
python3 -c "import importlib.metadata as m;print('ReportLab',m.version('reportlab'),'pypdf',m.version('pypdf'),'Playwright',m.version('playwright'),'PyMuPDF',m.version('PyMuPDF'))"
pandoc --version|sed -n '1p'
xelatex --version|sed -n '1p'
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
src=$PWD
d="$tmp/internal-law"
mkdir -p "$d"/{native,evidence,plates}
cp *.py Internal.lean lab.html "$d/"
cp native/{Two,Pair}.obl "$d/native/"
(
 cd "$d"
 lean Internal.lean >lean.log &
 lp=$!
 python3 dynamics.py
 python3 small.py
 python3 factor.py
 python3 closure.py
 python3 native.py >native.log &
 np=$!
 python3 render.py >vis.log &
 vp=$!
 wait "$vp"; cat vis.log
 python3 "$src/typeset.py" --check
 wait "$lp" || { cat lean.log; exit 1; }
 cat lean.log
 cmp lean.log "$src/evidence/lean.txt"
 if grep -E 'sorryAx|warning:|error:|_native\.' lean.log; then exit 1; fi
 wait "$np"; cat native.log
)
diff -qr native "$d/native"
for f in evidence/*.json index.html plates/*.svg;do cmp "$f" "$d/$f";done
echo 'PASS. Internal laws, predictive quotient, dissemination, native controls, interactive views, SVG and typeset proof.'
