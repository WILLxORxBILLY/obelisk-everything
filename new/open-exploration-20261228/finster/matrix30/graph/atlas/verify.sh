#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum --quiet -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp build.py render.py body.js tabs.js template.html images.sha256 "$tmp/"
(cd "$tmp" && python3 -B build.py && python3 -B render.py >verification.log && sha256sum --quiet -c images.sha256)
for f in data.json Population.html verification.log; do cmp "$f" "$tmp/$f"; done
cat verification.log
