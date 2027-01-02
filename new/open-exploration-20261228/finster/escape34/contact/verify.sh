#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --quiet -c images.sha256
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp"/{contact,plates,sharp}
cp ../plates/{template.html,body.js} "$tmp/plates/"
cp ../sharp/charge.csv "$tmp/sharp/"
cp build.py render.py active.js tabs.js images.sha256 "$tmp/contact/"
(cd "$tmp/contact" && python3 -B build.py && python3 -B render.py && sha256sum --quiet -c images.sha256) >"$tmp/contact/verification.log"
for f in Contact.html verification.log;do cmp "$f" "$tmp/contact/$f"; done
cat verification.log
