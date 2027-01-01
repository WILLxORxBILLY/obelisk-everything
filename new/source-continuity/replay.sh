#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
[[ "$B" == /* && -x "$B" ]]
python3 --version
lean --version
python3 -c 'import importlib.metadata as m;assert __debug__;print(*(k+" "+m.version(k) for k in ("cadquery","playwright","PyMuPDF","reportlab")))'
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
cp make.py finite.py Continuity.lean "$tmp"
mkdir "$tmp"/{native,data}
cp native/{Plane,Lift,Tariff}.obl "$tmp/native"
python3 inspect_models.py > "$tmp/geometry.log" &
cad=$!
python3 browser.py > "$tmp/browser.log" &
visual=$!
(
 cd "$tmp"
 lean Continuity.lean
 python3 make.py
 python3 finite.py
)
diff -qr "$tmp/native" native
diff -qr "$tmp/data" data
wait "$cad"
wait "$visual"
cat "$tmp"/{geometry,browser}.log
echo 'All specimens, receipts, traces and finite tables match. All checks exited zero.'
