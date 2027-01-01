#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
cleanup() { for f in check small native seeds replay formal; do if test -e "$work/$f"; then unlink "$work/$f"; fi; done; rmdir "$work"; }
trap cleanup EXIT
for n in check small seeds native replay; do
 python3 -B "$n.py" > "$work/$n"
 cmp "$n.log" "$work/$n"
 cat "$work/$n"
done
lean -j1 Hooks.lean > "$work/formal"
cmp lean.log "$work/formal"
if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$work/formal" Hooks.lean; then exit 1;fi
cat "$work/formal"
