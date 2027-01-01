#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
test -x "$B"
cp codes.csv stability.csv "$work/"
for n in check replay native; do
 python3 -B "$n.py" > "$work/$n"
 cmp "$n.log" "$work/$n"
 cat "$work/$n"
done
for n in codes.csv stability.csv; do cmp "$n" "$work/$n"; done
lean -j1 Bridge.lean > "$work/formal"
cmp lean.log "$work/formal"
if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$work/formal" Bridge.lean; then exit 1;fi
cat "$work/formal"
