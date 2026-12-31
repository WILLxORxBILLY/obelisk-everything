#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
tmp=$(mktemp -d)
trap 'python3 -c "import shutil,sys;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
python3 --version
python3 -c 'import matplotlib,numpy; assert __debug__; print("Matplotlib",matplotlib.__version__,"numpy",numpy.__version__)'
lean --version
python3 -u peers.py > "$tmp/peers" &
peer=$!
bash proofs.sh "$tmp" > "$tmp/proofs.txt" &
leanpid=$!
python3 -u native.py
(cd source/origin && python3 -u feedback.py)
cp -r source *.py rotate.js template.html "$tmp/"
mkdir "$tmp/data"
(
 cd "$tmp"
 python3 action.py
 python3 bounds.py
 python3 contract.py
 python3 plates.py
)
wait "$leanpid"
if grep -q 'sorryAx' "$tmp/proofs.txt"; then exit 1; fi
cp "$tmp/proofs.txt" "$tmp/data/"
cat "$tmp/proofs.txt"
diff -qr data "$tmp/data"
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo "Tables, plates, Lean receipts and interactive document reproduced"
python3 browser_check.py
wait "$peer"
cat "$tmp/peers"
echo "Replay complete"
