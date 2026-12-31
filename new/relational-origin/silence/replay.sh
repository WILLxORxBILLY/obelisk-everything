#!/usr/bin/env bash
# Run from the report root. Use the original toolchain for the Lincoln imports.
set -euo pipefail
: "${B:?Set B to the absolute path of the pinned obelisk-lang binary}"
export PYTHONDONTWRITEBYTECODE=1
L=${LEAN415:-lean}
"$L" --version | grep -F 'version 4.15.0'
cd silence
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
sha256sum -c upstream.sha256
(
  cd upstream
  for m in OnlyThoseTwo Now OneStart Begins EveryWorld Silence; do
    "$L" -o "$tmp/$m.olean" "$m.lean" > "$tmp/$m.log"
    if grep -E 'sorryAx|declaration uses .*sorry' "$tmp/$m.log"; then exit 1; fi
  done
)
for m in Bridge:silence Bank:bank Mark:mark Reuse:reuse; do
  "$L" -DwarningAsError=true "${m%:*}.lean" > "$tmp/proof"
  diff -u "../evidence/${m#*:}-lean.txt" "$tmp/proof"
done
echo 'Six original modules and four new Lean modules passed'
(python3 ../native.py Corner.obl; python3 star.py) > "$tmp/star"
diff -u ../evidence/silence-star.txt "$tmp/star"
(python3 fixture.py; python3 ../native.py Spine.obl Blind.obl) > "$tmp/spine"
diff -u ../evidence/bank-native.txt "$tmp/spine"
python3 bank.py > "$tmp/bank"
diff -u ../evidence/bank.txt "$tmp/bank"
(python3 receipt.py; python3 ../native.py Receipt.obl Prepared.obl) > "$tmp/receipt"
diff -u ../evidence/receipt.txt "$tmp/receipt"
python3 access.py > "$tmp/access"
diff -u ../evidence/access.txt "$tmp/access"
python3 ../native.py K4.obl > "$tmp/k4"
diff -u ../evidence/k4.txt "$tmp/k4"
echo 'Six native files, 59 judgments, each isolated reversal and all finite audits passed'
if [[ "${1:-}" == --visual ]]; then
  python3 -u visual.py |tee "$tmp/visual"
  diff -u ../evidence/silence-visual.txt "$tmp/visual"
fi
