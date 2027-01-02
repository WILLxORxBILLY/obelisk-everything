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
d="$tmp/realizations"
mkdir -p "$d"/{native,evidence,plates}
cp *.py Worlds.lean lab.html "$d/"
(
 cd "$d"
 lean Worlds.lean >lean.log &
 lp=$!
 python3 witness.py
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
echo 'PASS. Realization theorem, charged powers, snapshot decoding, native controls, interactive views, SVG and typeset proof.'
