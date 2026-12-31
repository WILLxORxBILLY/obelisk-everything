#!/usr/bin/env bash
# Run from new/relational-origin with the pinned interpreter in B.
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
)
cd enact
for m in Incidence:incidence Escape:escape Traffic:traffic Erasure:enact-erasure; do
  "$L" -DwarningAsError=true -o "$tmp/${m%:*}.olean" "${m%:*}.lean" > "$tmp/proof"
  diff -u "../evidence/${m#*:}-lean.txt" "$tmp/proof"
  if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/proof"; then exit 1; fi
done
echo 'Original frame and four new Lean modules passed'
python3 closure.py > "$tmp/c"
diff -u ../evidence/enact-closure.txt "$tmp/c"
python3 twins.py > "$tmp/t"
diff -u ../evidence/traffic.txt "$tmp/t"
echo 'Rank-four closure, finite detection, escape and 4096 calls on both streams passed'
(python3 native.py; python3 ../native.py Complement.obl Erasure.obl) > "$tmp/n"
diff -u ../evidence/enact-native.txt "$tmp/n"
(python3 echo.py; python3 ../native.py Echo.obl) > "$tmp/e"
diff -u ../evidence/echo-native.txt "$tmp/e"
echo 'Three native programs and 56 isolated judgment reversals passed'
if [[ "${1:-}" == --visual ]]; then
  python3 -u visual.py | tee "$tmp/v"
  diff -u ../evidence/enact-visual.txt "$tmp/v"
fi
