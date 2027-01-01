#!/bin/sh
set -eu
p=$(realpath "$1")
cd "$(dirname "$0")"
file=$PWD/peers.sha256
(cd "$p";sha256sum -c "$file")
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
for f in coherent-contact-cover mixed-contact-concurrency;do
 (cd "$p";node "$f-replay.js") >"$d/actual"
 cmp "$p/$f-replay.json" "$d/actual"
 echo "$f matched"
done
