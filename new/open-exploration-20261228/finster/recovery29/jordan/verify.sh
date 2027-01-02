#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B check.py >"$w/check"
cmp check.log "$w/check"
cat "$w/check"
lean -j1 Contact.lean >"$w/lean"
cmp lean.log "$w/lean"
echo 'Lean scalar controls matched'
