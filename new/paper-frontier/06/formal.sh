#!/bin/sh
set -eu
: "${LEAN36:?set LEAN36 to the absolute path of Lean 4.36.0}"
"$LEAN36" --version | grep '4.36.0'
here=$(pwd)
work=$(mktemp -d)
trap 'rm -f "$work/PairFold.lean" "$work/PairFold.olean" "$work/actual.log"; rmdir "$work"' EXIT
git show d92abba426b55635cc47e15e88d22c280556e9bf:2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean >"$work/PairFold.lean"
(cd "$work"; "$LEAN36" -o PairFold.olean PairFold.lean)
export LEAN_PATH="$work"
"$LEAN36" -DwarningAsError=true "$here/Walk.lean" >"$work/actual.log"
"$LEAN36" -DwarningAsError=true "$here/Slots.lean" >>"$work/actual.log"
diff -u lean.log "$work/actual.log"
test -z "$(grep -e 'sorryAx' "$work/actual.log" || true)"
cat "$work/actual.log"
