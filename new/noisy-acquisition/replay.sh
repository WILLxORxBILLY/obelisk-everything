#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
test "$(git -C "$M" rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
root="$PWD"
python3 --version
python3 -c 'import numpy,matplotlib,importlib.metadata as m;assert __debug__;print(numpy.__version__,matplotlib.__version__,m.version("playwright"))'
node --version
lean --version
node source/packet/quadratic-check.mjs | diff -u source/packet/quadratic-checks.json -
node source/packet/certification-check.mjs | diff -u source/packet/certification-checks.json -
python3 -IB source/obl/gap.py | diff -u source/obl/gap.log -
echo 'Both pinned Node outputs and OBL gap log and JSON reproduced'
(
  lean Grid.lean
  lean source/Contact.lean
  lean source/Reuse.lean
  cd "$M"
  lake env lean "$root/source/obl/Audit.lean" > "$tmp/sharp.log"
  diff -u "$root/evidence/peer-lean.txt" "$tmp/sharp.log"
  cat "$tmp/sharp.log"
) > "$tmp/lean.log" &
math=$!
cp -r source native *.py template.html "$tmp/"
mkdir "$tmp/data" "$tmp/plates"
cp data/native.json "$tmp/data"
(
  cd "$tmp"
  python3 checks.py > check.log &
  q=$!
  python3 excess.py > pos.log &
  p=$!
  python3 native.py > machine.log
  python3 drift.py >> machine.log
  wait "$p"
  python3 active.py >> machine.log
  wait "$q"
  python3 render.py
  python3 browser.py > ui.log
)
wait "$math"
if grep -q 'sorryAx' "$tmp/lean.log";then exit 1;fi
cat "$tmp/"{lean,check,pos,machine,ui}.log
diff -qr data "$tmp/data"
diff -qr native "$tmp/native"
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo 'All data, native programs, plots and interactive HTML matched'
echo 'Replay complete'
