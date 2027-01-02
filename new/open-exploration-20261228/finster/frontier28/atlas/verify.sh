#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/atlas" "$tmp/charts" "$tmp/spin"
cp ../charts/ledger.csv "$tmp/charts/"
cp ../spin/mesh.csv "$tmp/spin/"
mkdir "$tmp/lorentz";cp ../lorentz/patterns.csv "$tmp/lorentz/"
cp *.py *.js template.html images.sha256 "$tmp/atlas/"
(cd "$tmp/atlas" && python3 -B boost.py && python3 -B build.py && python3 -B render.py >render.log && sha256sum --quiet -c images.sha256)
cmp "$tmp/atlas/boost.csv" boost.csv
cmp "$tmp/atlas/Frontier.html" Frontier.html
cmp "$tmp/atlas/render.log" render.log
cat render.log
