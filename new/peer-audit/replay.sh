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
d="$tmp/peer-audit"
mkdir -p "$d"/{native,evidence,plates}
cp cross.cpp *.py Peer.lean lab.html "$d/"
cp native/Path.obl "$d/native"
(
 cd "$d"
 lean Peer.lean >lean.log &
 lp=$!
 g++ --version|sed -n "1p"
 g++ -std=c++20 -O3 -Wall -Wextra -Werror cross.cpp -o cross
 ./cross
 python3 audit.py
 python3 common.py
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
echo 'PASS. Peer audit, direct rows, one-turn tests, chain distance, finite controls, interactive views, SVG and typeset proof.'
