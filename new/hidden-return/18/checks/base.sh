#!/bin/sh
set -eu
mkdir "$1/studies18"
cp -R ../0[4-9] ../1[0-7] "$1/studies18/"
cd "$1/studies18/17"
sed -n '/^sh checks\/base.sh/,/^pdftoppm .*plate/p' replay.sh | sh -es "$1"
sha256sum --quiet -c SHA256SUMS
echo 'Earlier computational chain through 17 checked'
