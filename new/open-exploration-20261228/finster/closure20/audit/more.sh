#!/bin/sh
set -eu
p=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
for f in ../complement/source.sha256 ../frames/source.sha256;do
 path=$(realpath "$f")
 (cd "$p";sha256sum -c "$path")
done
for f in selected-square-duality seed-enlistment;do
 (cd "$p";node "$f-replay.js") >"$d/out"
 cmp "$p/$f-replay.json" "$d/out"
 echo "$f matched"
done
