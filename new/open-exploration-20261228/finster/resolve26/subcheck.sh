#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sh entropy/verify.sh >"$tmp/log"
cmp entropy/verification.log "$tmp/log"
python3 -B entropy/maximum.py >"$tmp/log"
cmp entropy/maximum.log "$tmp/log"
echo '166 verified including maximum'
sh rigid/verify.sh
echo '167 verified'
cd cross
for name in test audit; do
 python3 -B "$name.py" > "$tmp/$name"
 cmp "$name.log" "$tmp/$name"
done
lean -j1 Count.lean > "$tmp/lean"
cmp lean.log "$tmp/lean"
echo '168 verified'
