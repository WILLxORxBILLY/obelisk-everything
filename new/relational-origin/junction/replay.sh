#!/usr/bin/env bash
# From the report root, set B to the pinned interpreter.
set -euo pipefail
: "${B:?Set B to the absolute path of the pinned obelisk-lang binary}"
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
for entry in Shared:shared Arity:arity Stars:stars; do
  lean -DwarningAsError=true "junction/${entry%:*}.lean" > "$tmp/lean"
  diff -u "evidence/${entry#*:}-lean.txt" "$tmp/lean"
done
echo 'Three Lean modules match'
python3 junction/graph.py > "$tmp/graph"
diff -u evidence/shared-graph.txt "$tmp/graph"
(
  cd junction
  python3 ../native.py Contact.obl Bypass.obl
  python3 contact.py
) > "$tmp/native"
diff -u evidence/shared-native.txt "$tmp/native"
(
  cd junction
  python3 ../native.py Arity.obl
  python3 arity.py
) > "$tmp/arity"
diff -u evidence/arity.txt "$tmp/arity"
(
  cd junction
  python3 live.py
  python3 ../native.py Trap.obl Live.obl
  python3 stars.py
) > "$tmp/stars"
diff -u evidence/stars.txt "$tmp/stars"
echo 'Five native suites, 73 individual reversals, the type rejection, 400 line trials and the finite audits match'
if [[ "${1:-}" == --visual ]]; then
  python3 junction/visual.py > "$tmp/visual"
  diff -u evidence/shared-visual.txt "$tmp/visual"
  cat "$tmp/visual"
fi
