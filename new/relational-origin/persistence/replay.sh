#!/usr/bin/env bash
# Run in the report directory with the pinned native interpreter in B.
set -euo pipefail
: "${B:?set B to the path of the compiled interpreter}"
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
lean -o "$tmp/Links.olean" exterior/Links.lean > "$tmp/links"
for pair in Cut:cut Degree:degree Echo:echo Join:join Half:half; do
  lean -DwarningAsError=true "persistence/${pair%:*}.lean" > "$tmp/lean"
  diff -u "evidence/${pair#*:}-lean.txt" "$tmp/lean"
done
echo 'Five Lean modules match'
for entry in control degree histogram join midpoint; do
  python3 "persistence/$entry.py" > "$tmp/output"
  diff -u "evidence/$entry.txt" "$tmp/output"
done
echo 'Five numerical audits match'
python3 persistence/native.py
python3 persistence/branch.py
(
  cd persistence
  python3 ../native.py Idle.obl Split.obl DegreeTwo.obl > "$tmp/base"
  python3 ../native.py Anonymous.obl > "$tmp/tree"
  python3 ../native.py TwoBitsOnEdges.obl Halves.obl > "$tmp/half"
)
diff -u evidence/persistent-native.txt "$tmp/base"
diff -u evidence/anonymous-native.txt "$tmp/tree"
diff -u evidence/midpoint-native.txt "$tmp/half"
echo 'Six native files, 40 judgments and their isolated reversals match'
if [[ "${1:-}" == "--visual" ]]; then
  python3 persistence/browser.py > "$tmp/browser"
  diff -u evidence/boundary-js.txt "$tmp/browser"
  python3 persistence/plates.py
  echo 'Explorer and plates passed'
fi
