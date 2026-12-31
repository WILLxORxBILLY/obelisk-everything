#!/usr/bin/env bash
# Run from new/relational-origin with the installed Rust evaluator.
set -euo pipefail
: "${B:?Set B to the absolute path of the pinned obelisk-lang executable}"
L=${LEAN415:-lean}
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd pulse
"$L" --version | grep -F 'version 4.15.0'
python3 --version
sha256sum -c peer.sha256
for file in Pulse Root; do
    "$L" -DwarningAsError=true -o "$tmp/$file.olean" "$file.lean" > "$tmp/out"
    diff -u "../evidence/pu-$file.txt" "$tmp/out"
    if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/out"; then exit 1; fi
    cat "$tmp/out"
done
python3 -u prices.py | tee "$tmp/log"
diff -u ../evidence/pu-prices.txt "$tmp/log"
# The root fixtures and scalar requests are independent reads of the verified tables.
# A failed branch must make the entire replay fail.
(
  python3 -u cross.py > "$tmp/bridge"
  diff -u ../evidence/pu-cross.txt "$tmp/bridge"
) &
pid=$!
{ python3 -u calls.py; python3 -u ../native.py Root6.obl Root8.obl; } | tee "$tmp/log"
diff -u ../evidence/pu-calls.txt "$tmp/log"
wait "$pid"
cat "$tmp/bridge"
python3 -u paired.py | tee "$tmp/log"
diff -u ../evidence/pu-paired.txt "$tmp/log"
python3 render.py
if [[ "${1:-}" == --visual ]]; then
    python3 -u visual.py | tee "$tmp/log"
    diff -u ../evidence/pu-visual.txt "$tmp/log"
fi
echo 'Reports 50–53 replayed'
