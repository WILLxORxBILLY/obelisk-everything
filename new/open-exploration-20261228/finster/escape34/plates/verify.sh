#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --quiet -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp"/plates
mkdir "$tmp"/tail
cp ../tail/coverage.csv "$tmp"/tail/
cp build.py render.py body.js tabs.js template.html images.sha256 "$tmp/plates/"
(cd "$tmp/plates" && python3 -B build.py && python3 -B render.py && sha256sum --quiet -c images.sha256) >"$tmp/plates/verification.log"
for f in data.json Reserve.html verification.log;do cmp "$f" "$tmp/plates/$f"; done
cat verification.log
