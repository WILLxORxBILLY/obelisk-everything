#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum --quiet -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/atlas" "$tmp/alignment" "$tmp/restitution"
cp ../alignment/mesh.csv "$tmp/alignment/"
cp ../restitution/radii.csv "$tmp/restitution/"
cp build.py audit.py render.py template.html tabs.js body.js images.sha256 "$tmp/atlas/"
(
    cd "$tmp/atlas"
    python3 -B build.py
    python3 -B audit.py
    python3 -B render.py >render.log
    sha256sum --quiet -c images.sha256
)
for f in data.json Recovery.html render.log
do
    cmp "$f" "$tmp/atlas/$f"
done
cat render.log
