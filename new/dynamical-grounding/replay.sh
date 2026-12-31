#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
test -x "$ELLIS_LEAN/lean"
tmp=$(mktemp -d)
trap 'python3 -c "import shutil,sys;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
python3 --version
python3 -c 'import matplotlib,numpy; assert __debug__; print("Matplotlib",matplotlib.__version__,"numpy",numpy.__version__)'
lean --version
(
    export LEAN_PATH="$tmp"
    lean -o "$tmp/PairFold.olean" PairFold.lean
    lean Walk.lean > "$tmp/walk.txt"
    lean -o "$tmp/Operational.olean" Operational.lean > "$tmp/parent.txt"
    lean Binding.lean > "$tmp/axioms.txt"
    lean Dynamics.lean > "$tmp/dynamics.txt"
) &
proof=$!
bash ellis.sh "$tmp" > "$tmp/ellis.txt" &
waves=$!
python3 -I source/peer/packet.py | diff -u source/peer/six.json -
sha256sum source/peer/six.json
python3 -u native.py "$B"
cp -r source *.py rotate.js template.html "$tmp/"
mkdir "$tmp/data"
(
  cd "$tmp"
  python3 path.py
  python3 inverse.py
  python3 graph.py
  python3 independent.py
)
wait "$waves"
wait "$proof"
for a in walk parent axioms dynamics ellis; do
    diff -u "data/$a.txt" "$tmp/$a.txt"
    cp "$tmp/$a.txt" "$tmp/data/"
    cat "$tmp/$a.txt"
done
(cd "$tmp" && python3 plates.py)
diff -qr data "$tmp/data"
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo "All experimental records, audit tables, plots and HTML reproduced"
python3 browser_check.py
echo "Replay complete"
