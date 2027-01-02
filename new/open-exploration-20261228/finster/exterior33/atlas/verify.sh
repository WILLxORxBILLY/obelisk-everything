#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --quiet -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp"/{atlas,translate,response,active}
cp ../translate/trials.csv "$tmp/translate/"
cp ../response/stair.csv "$tmp/response/"
cp ../active/tree.bin "$tmp/active/"
cp build.py render.py body.js tabs.js template.html images.sha256 "$tmp/atlas/"
(cd "$tmp/atlas" && python3 -B build.py && python3 -B render.py >verification.log && sha256sum --quiet -c images.sha256)
for f in data.json Population.html verification.log;do cmp "$f" "$tmp/atlas/$f"; done
cat verification.log
