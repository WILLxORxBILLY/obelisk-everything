#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
root=$(git rev-parse --show-toplevel)
tmpdir=$(mktemp -d)
echo "Temporary checks under $tmpdir"
if [ "$#" = 0 ]; then
  bash native/build.sh "$root" "$tmpdir/bin"
  bin=$tmpdir/bin
else
  bin=$(cd "$1" && pwd)
fi
export PYTHONDONTWRITEBYTECODE=1
python3 --version
git --version
node --version
lean --version
for f in proofs/Orbit.lean native/Compatible.lean branches/Hit.lean; do
  lean -DwarningAsError=true "$f"
done
python3 native/replay.py "$root" "$bin" "$tmpdir/receipts" > "$tmpdir/replay.log"
diff -r native/receipts "$tmpdir/receipts"
diff native/replay.log "$tmpdir/replay.log"
python3 native/stock.py | diff native/stock.log -
echo "Native specimens, controls, receipts and stock tables matched"
python3 gadget.py | cmp Joint.obl -
"$bin/obelisk-lang" run Joint.obl | cmp logs/Joint.log -
python3 cleanup.py "$bin/obelisk-lang"
python3 gauss.py | diff logs/gauss.log -
git show 55469b89d591b89fb0f90f5999773428ecd1059a:new/joint-acquisition-frontier/delayed-production/signed-local-replay.js | node | cmp logs/hex.json -
python3 charge.py | diff logs/charge.log -
echo "Joint, Gauss and hexagon controls matched"
python3 -I branches/check.py --pins
python3 -I branches/feedback_obl.py "$bin/obelisk-lang" --emit "$tmpdir/Gate.obl" --plate "$tmpdir/Gate.svg"
cmp "$tmpdir/Gate.obl" branches/Gate.obl
cmp "$tmpdir/Gate.svg" branches/Gate.svg
python3 history/controls.py | diff history/controls.log -
mkdir -p "$tmpdir/history"
cp history/checkpoint.py "$tmpdir/history"
python3 "$tmpdir/history/checkpoint.py"
cmp "$tmpdir/history/checkpoint.json" history/checkpoint.json
cmp "$tmpdir/history/graph.json" history/graph.json
python3 verify.py | tee "$tmpdir/check.log"
diff logs/check.log "$tmpdir/check.log"
echo "PASS • all checks completed"
