#!/usr/bin/env bash
# Run in new/relational-origin after building the pinned native evaluator.
set -euo pipefail
: "${B:?Set B to an absolute executable path}"
L=${LEAN415:-lean}
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd aperture
"$L" --version | grep -F 'version 4.15.0'
python3 --version
for file in Omission Guard; do
    "$L" -DwarningAsError=true -o "$tmp/$file.olean" "$file.lean" > "$tmp/log"
    diff -u "../evidence/ap-$file.txt" "$tmp/log"
    if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/log"; then exit 1; fi
    cat "$tmp/log"
done
for script in omit twins guard native; do
    python3 -u "$script.py" | tee "$tmp/log"
    diff -u "../evidence/ap-$script.txt" "$tmp/log"
done
python3 ../native.py Shadow.obl | tee "$tmp/log"
diff -u ../evidence/ap-shadow.txt "$tmp/log"
python3 render.py
if [[ "${1:-}" == --visual ]]; then
    python3 -u visual.py | tee "$tmp/log"
    diff -u ../evidence/ap-visual.txt "$tmp/log"
fi
