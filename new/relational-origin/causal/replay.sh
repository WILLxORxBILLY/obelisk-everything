#!/usr/bin/env bash
# Run from new/relational-origin with B set to the pinned binary.
set -euo pipefail
: "${B:?Set B to an absolute path to obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
L=${LEAN415:-lean}
"$L" --version | grep -F 'version 4.15.0'
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
(
  cd silence
  sha256sum -c upstream.sha256
  (cd upstream; "$L" -o "$tmp/OnlyThoseTwo.olean" OnlyThoseTwo.lean) > "$tmp/frame"
)
cd causal
for pair in Tree:causal-tree Panel:panel Live:live Shift:causal-shift Permanent:permanent; do
  "$L" -DwarningAsError=true -o "$tmp/${pair%:*}.olean" "${pair%:*}.lean" > "$tmp/proof"
  diff -u "../evidence/${pair#*:}-lean.txt" "$tmp/proof"
  if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/proof"; then exit 1; fi
done
echo 'Five Lean modules passed with the pinned frame'
python3 check.py > "$tmp/rows"
diff -u ../evidence/causal-check.txt "$tmp/rows"
echo '480 and 32256 inner cuts, 81 local tables and three peer fixtures passed'
python3 bounds.py > "$tmp/prices"
diff -u ../evidence/causal-bounds.txt "$tmp/prices"
echo 'All 484457 local tables on 145 labelled trees, completion and defect controls passed'
(python3 native.py; python3 ../native.py Chain4.obl Chain6.obl) > "$tmp/native"
diff -u ../evidence/causal-native.txt "$tmp/native"
echo '32 dictionary entries, two native programs, 26 isolated judgment reversals and two refusal controls passed'
if [[ "${1:-}" == --visual ]]; then
  python3 -u visual.py | tee "$tmp/visual"
  diff -u ../evidence/causal-visual.txt "$tmp/visual"
fi
