#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${BIN:?absolute path to native CLI}"
export STUDY="${STUDY:-$(cd ../.. && pwd)}"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
cp "$STUDY/../Protected.lean" "$d/"
(cd "$d";lean -j2 -DwarningAsError=true -o Protected.olean Protected.lean) | diff -u "$STUDY/../logs/Protected.log" -
LEAN_PATH="$d" lean -j2 -DwarningAsError=true Moments.lean | diff -u Moments.log -
python3 -IB moments.py "$BIN" | diff -u moments.log -
echo 'PASS five prime-list splits, numeral packing, sharp radii, eight Lean declarations and eight native verdict pairs'
