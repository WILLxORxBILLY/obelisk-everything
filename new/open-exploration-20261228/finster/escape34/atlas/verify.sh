#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --quiet -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp"/{atlas,hinge,insert}
cp ../hinge/turn.json "$tmp/hinge/"
cp ../insert/costs.csv "$tmp/insert/"
cp build.py render.py body.js tabs.js template.html images.sha256 "$tmp/atlas/"
(cd "$tmp/atlas" && python3 -B build.py && python3 -B render.py && sha256sum --quiet -c images.sha256) >"$tmp/atlas/verification.log"
for f in data.json Population.html verification.log;do cmp "$f" "$tmp/atlas/$f"; done
cat verification.log
