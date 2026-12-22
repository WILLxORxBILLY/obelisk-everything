#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
here="$PWD"
OBELISK_REPO=${OBELISK_REPO:-"$here/../chatgpt-intake"}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for name in paired switch join binary; do
    python3 -B "$name.py" > "$work/$name.log"
    diff -u "$name.log" "$work/$name.log"
    tail -1 "$name.log"
done
lean -j2 -DwarningAsError=true Inevitable.lean > "$work/Inevitable.log"
diff -u Inevitable.log "$work/Inevitable.log"
lean -j2 -DwarningAsError=true -o "$work/Pairs.olean" Pairs.lean > "$work/Pairs.log"
diff -u Pairs.log "$work/Pairs.log"
(
    cd "$OBELISK_REPO"
    export LEAN_PATH=$(printf '%s:' "$work" .lake/build/lib/lean .lake/packages/*/.lake/build/lib/lean)
    lean -j2 -DwarningAsError=true "$here/Phase.lean"
) > "$work/Phase.log"
diff -u Phase.log "$work/Phase.log"
cat Inevitable.log Phase.log Pairs.log
echo "All seven replays match."
