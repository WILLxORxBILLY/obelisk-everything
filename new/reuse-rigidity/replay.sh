#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
trap 'python3 -c "import shutil,sys;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
python3 --version
python3 -c 'import matplotlib,numpy; assert __debug__; print("Matplotlib",matplotlib.__version__,"numpy",numpy.__version__)'
g++ --version | head -1
node --version
lean --version
node source/packet/reuse-check.mjs | diff -u source/packet/reuse-checks.json -
node source/packet/verify.mjs | diff -u source/packet/checks.json -
echo 'Pinned packet checks reproduced'
(
  lean Reuse.lean
  lean Return.lean
  lean source/origin/Omission.lean > "$tmp/peer.txt"
  grep 'depends on axioms' "$tmp/peer.txt"
) > "$tmp/lean.txt" &
proof=$!
for p in links panels directions; do
    g++ -std=c++20 -O3 -Wall -Wextra "$p.cpp" -o "$tmp/$p"
done
for n in {3..9}; do "$tmp/links" "$n" > "$tmp/r$n" 2>> "$tmp/log"; done
cat "$tmp/log"
"$tmp/panels" | tee "$tmp/panels.txt"
wait "$proof"
if grep -q 'sorryAx' "$tmp/lean.txt"; then exit 1; fi
cat "$tmp/lean.txt"
mkdir "$tmp/data"
cp -r source *.py template.html "$tmp/"
(
 cd "$tmp"
 python3 audit.py .
 python3 directions.py "$tmp"
 python3 charge.py .
 python3 no_unit.py
 python3 routing.py
 python3 render.py
)
diff -qr data "$tmp/data"
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo 'Tables, plots and HTML match'
python3 native.py
python3 browser_check.py
echo 'Replay complete'
