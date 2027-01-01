#!/bin/sh
set -eu
src=$(realpath "$1")
cd "$(dirname "$0")"
ep=$(realpath ../../bridge/endpoint)
bulk=$(realpath ../../consistency/bulk)
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
export TMPDIR=$d
(cd "$src"; sha256sum -c "$ep/source.sha256") >"$d/verified"
test "$(wc -l <"$d/verified")" = 134
(cd "$ep"; sh independent.sh "$src") >"$d/independent"
cmp "$ep/independent.log" "$d/independent"
(cd "$ep"; sh coverage.sh "$src" lower) >"$d/low"
rc=0
(cd "$ep"; sh coverage.sh "$src" upper) >"$d/partial" || rc=$?
test "$rc" = 1
(cd "$bulk"; sh replay.sh "$src") >"$d/last"
for f in low partial last;do tail -1 "$d/$f";done >"$d/out"
cmp full.log "$d/out"
cat "$d/out"
