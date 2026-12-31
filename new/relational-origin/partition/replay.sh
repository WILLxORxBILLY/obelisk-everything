#!/usr/bin/env bash
# From new/relational-origin. The B executable must be an absolute path.
set -euo pipefail
: "${B:?Set B to the absolute path of the pinned obelisk-lang binary}"
export PYTHONDONTWRITEBYTECODE=1
L=${LEAN415:-lean}
"$L" --version | grep -F 'version 4.15.0'
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
(
  cd silence
  sha256sum -c upstream.sha256
  (cd upstream; "$L" -o "$tmp/OnlyThoseTwo.olean" OnlyThoseTwo.lean) > "$tmp/frame"
  "$L" -o "$tmp/Mark.olean" Mark.lean > "$tmp/mark"
  diff -u ../evidence/mark-lean.txt "$tmp/mark"
)
cd partition
for m in Transport:partition Lift:lift Counts:counts Packing:packing Star:star; do
  "$L" -DwarningAsError=true "${m%:*}.lean" > "$tmp/proof"
  diff -u "../evidence/${m#*:}-lean.txt" "$tmp/proof"
  if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/proof"; then exit 1; fi
done
echo 'Original frame, prior Mark module and five new Lean files passed'
python3 model.py > "$tmp/base"
diff -u ../evidence/partition.txt "$tmp/base"
(python3 native.py; python3 ../native.py Lifted.obl) > "$tmp/lift"
diff -u ../evidence/lift-native.txt "$tmp/lift"
(python3 move.py; python3 ../native.py Interleave.obl) > "$tmp/moves"
diff -u ../evidence/interleave.txt "$tmp/moves"
(python3 star_native.py; python3 ../native.py Stars.obl) > "$tmp/star-native"
diff -u ../evidence/fresh-star-native.txt "$tmp/star-native"
echo 'Three native files and 87 isolated reversals passed'
python3 stars.py > "$tmp/stars"
diff -u ../evidence/fresh-stars.txt "$tmp/stars"
python3 law.py > "$tmp/law"
diff -u ../evidence/partition-law.txt "$tmp/law"
python3 trees.py > "$tmp/tree"
diff -u ../evidence/tree.txt "$tmp/tree"
echo 'Counts, laws, incidence matrices, packed joins, refusals and splits passed'
if [[ "${1:-}" == --visual ]]; then
  python3 -u visual.py |tee "$tmp/visual"
  diff -u ../evidence/partition-visual.txt "$tmp/visual"
fi
