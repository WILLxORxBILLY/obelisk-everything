#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for i in rank dual mirror; do
 sh "$i/verify.sh" >"$w/$i"
 cmp "$i/verification.log" "$w/$i"
 cat "$w/$i"
done
python3 -B instances.py >"$w/inc"
cmp instances.log "$w/inc"
cat "$w/inc"
lean -j1 Contact.lean >"$w/lean"
cmp lean.log "$w/lean"
echo "Contact Lean matched"
