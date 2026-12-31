#!/usr/bin/env bash
# Run from new/relational-origin. Lean artifacts go into an isolated directory.
set -euo pipefail
: "${B:?Set B to the absolute path of obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
L=${LEAN415:-lean}
"$L" --version | grep -F 'version 4.15.0'
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd obligation
for file in Order Frontier Kernel; do
    "$L" -DwarningAsError=true -o "$tmp/$file.olean" "$file.lean" > "$tmp/proof"
    diff -u "../evidence/obl-$file.txt" "$tmp/proof"
    if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/proof"; then exit 1; fi
    echo "Lean $file and printed dependencies passed"
done
for file in net blocks fold undo side; do
    python3 "$file.py" > "$tmp/out"
    diff -u "../evidence/obl-$file.txt" "$tmp/out"
    cat "$tmp/out"
done
python3 ../native.py Controls.obl > "$tmp/flips"
diff -u ../evidence/obl-flips.txt "$tmp/flips"
cat "$tmp/flips"
python3 feedback.py > "$tmp/native"
diff -u ../evidence/obl-native.txt "$tmp/native"
cat "$tmp/native"
python3 render.py
echo 'Native body, traces and interactive data reproduced'
if [[ "${1:-}" == --visual ]]; then
    python3 -u visual.py | tee "$tmp/visual"
    diff -u ../evidence/obl-visual.txt "$tmp/visual"
fi
