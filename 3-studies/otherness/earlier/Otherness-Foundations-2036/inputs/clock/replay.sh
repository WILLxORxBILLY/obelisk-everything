#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for f in Clock Window Ladder; do
 echo "Replaying $f"
 (cd "$work"; python3 -B "$here/$f.py" > "$f.log")
 diff -u "$f.log" "$work/$f.log"
done
diff -u Menus.json "$work/Menus.json"
if test "$#" -gt 0; then
 (cd "$1"; lake env lean --version; lake env lean "$here/Lock.lean") > "$work/run"
 head -1 "$work/run"
 tail -n +2 "$work/run" > "$work/Lock.log"
 diff -u Lock.log "$work/Lock.log"
 if grep -E "admit|sorry|^axiom " Lock.lean Lock.log; then exit 1; fi
 echo "Lock.lean matched"
fi
echo "Checking inherited material"
bash previous/replay.sh "$@"
echo "Done"
