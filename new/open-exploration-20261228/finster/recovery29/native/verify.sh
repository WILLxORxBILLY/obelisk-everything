#!/bin/sh
set -eu
cd "$(dirname "$0")"
: "${B:?Set B to the obelisk-lang executable}"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for f in panels audit native; do
  python3 -B "$f.py" >"$w/$f"
  cmp "$w/$f" "$f.log"
  cat "$w/$f"
done
lean -j1 Panels.lean >"$w/lean"
cmp "$w/lean" lean.log
echo 'Lean scalar and Boolean controls matched'
