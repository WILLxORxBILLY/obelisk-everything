#!/usr/bin/env bash
# Start in new/relational-origin after building the pinned native evaluator.
set -euo pipefail
: "${B:?Set B to an absolute path to the pinned obelisk-lang}"
L=${LEAN415:-lean}
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
export LEAN_PATH="$tmp"
cd resident
"$L" --version | grep -F 'version 4.15.0'
python3 --version
node --version
sha256sum -c peer.sha256
(
 cd peer
 node reuse-check.mjs | diff -u reuse-checks.json -
 node verify.mjs | diff -u checks.json -
 echo 'Two upstream scripts reproduce both packet JSON files'
)
for file in Excess Contact Routing; do
 "$L" -DwarningAsError=true -o "$tmp/$file.olean" "$file.lean" > "$tmp/log"
 diff -u "../evidence/res-$file.txt" "$tmp/log"
 if grep -Eq 'sorryAx|declaration uses .*sorry' "$tmp/log"; then exit 1; fi
 cat "$tmp/log"
done
for file in slack route unit pole native live clean; do
 {
   case "$file" in
     native) python3 -u resident.py; python3 ../native.py Reuse.obl ;;
     live) python3 -u live.py; python3 ../native.py Live6.obl Live8.obl ;;
     clean) python3 -u clean.py; python3 ../native.py Clean6.obl Clean8.obl ;;
     *) python3 -u "$file.py" ;;
   esac
 } | tee "$tmp/log"
 diff -u "../evidence/res-$file.txt" "$tmp/log"
done
python3 render.py
if [[ "${1:-}" == --visual ]]; then
 python3 -u visual.py | tee "$tmp/log"
 diff -u ../evidence/res-visual.txt "$tmp/log"
fi
echo 'Reports 47–49 replayed'
