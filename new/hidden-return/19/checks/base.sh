#!/bin/sh
set -eu
mkdir "$1/studies19"
cp -R ../0[4-9] ../1[0-8] "$1/studies19/"
cd "$1/studies19/18"
sed -n '/^sh checks\/base.sh/,$p' replay.sh | sh -es "$1"
sha256sum --quiet -c SHA256SUMS
echo 'Earlier computational chain through 18 checked'
