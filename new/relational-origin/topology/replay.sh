#!/usr/bin/env bash
# Start in new/relational-origin with B pointing at the pinned native executable.
set -euo pipefail
: "${B:?Set B to the absolute path of obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
L=${LEAN415:-lean}
"$L" --version | grep -F 'version 4.15.0'
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd topology
for file in Service Cotree Adapter Leaf; do
    "$L" -DwarningAsError=true -o "$tmp/$file.olean" "$file.lean" > "$tmp/proof"
    diff -u "../evidence/top-$file.txt" "$tmp/proof"
    if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/proof"; then exit 1; fi
done
echo 'Four Lean modules checked with their printed axiom dependencies'
python3 audit.py > "$tmp/general"
diff -u ../evidence/top-general.txt "$tmp/general"
echo '771 graphs, 27960 rotations and 2583 unrestricted tables passed'
python3 tours.py > "$tmp/tours"
diff -u ../evidence/top-tours.txt "$tmp/tours"
echo 'Signed chain tours through 12 and tree checks through 16 passed'
python3 bank.py > "$tmp/bank"
diff -u ../evidence/top-bank.txt "$tmp/bank"
echo '6720 ordered triangle embeddings and 7560 sparse nonzero inputs passed'
python3 ../native.py Show.obl Substitute.obl Bypass.obl > "$tmp/flips"
diff -u ../evidence/top-flips.txt "$tmp/flips"
echo 'Three native controls and 27 isolated reversals passed'
python3 native.py > "$tmp/native"
diff -u ../evidence/top-native.txt "$tmp/native"
cat "$tmp/native"
python3 atlas.py
echo 'Native traces, compiled sources and embedded graph data reproduced'
if [[ "${1:-}" == --visual ]]; then
    python3 -u visual.py | tee "$tmp/visual"
    diff -u ../evidence/top-visual.txt "$tmp/visual"
fi
