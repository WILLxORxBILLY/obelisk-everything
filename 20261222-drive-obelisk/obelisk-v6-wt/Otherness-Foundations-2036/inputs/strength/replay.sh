#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
for f in Check Bent Graph Schedule Clock Ladder; do
 echo "Checking $f"
 (cd "$work"; python3 -B "$here/$f.py" > "$f.log")
 diff -u "$f.log" "$work/$f.log"
done
diff -u Data.json "$work/Data.json"
diff -u Menus.json "$work/Menus.json"
if test "$#" -gt 0; then
 (cd "$1"; lake env lean --version; lake env lean "$here/Strength.lean") > "$work/run"
 head -1 "$work/run"
 tail -n +2 "$work/run" > "$work/Strength.log"
 diff -u Strength.log "$work/Strength.log"
 if grep -E 'admit|sorry|^axiom ' Strength.lean Strength.log; then exit 1; fi
 test "$(grep -c 'depends on axioms' Strength.log)" -eq 7
 echo "Strength.lean matched"
fi
echo "Checking inherited material"
bash previous/replay.sh "$@"
echo 'All requested replays passed.'
