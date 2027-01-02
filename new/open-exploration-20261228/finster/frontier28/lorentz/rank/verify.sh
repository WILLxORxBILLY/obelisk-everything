#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for f in check replay; do
 python3 -B "$f.py" >"$w/$f"
 cmp "$f.log" "$w/$f"
 cat "$w/$f"
done
echo 'Both rank calculations agree.'
