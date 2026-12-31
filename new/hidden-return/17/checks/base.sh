#!/bin/sh
set -eu
mkdir "$1/studies17"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 ../11 ../12 ../13 ../14 ../15 ../16 "$1/studies17/"
cd "$1/studies17/16"
for part in base core;do sh checks/$part.sh "$1" >checks/$part.log;done
python3 experiments.py >checks/atlas.log
sed -n '/^sh checks\/extension.sh/,/^test .*Projection.log/p' replay.sh|sh -es "$1"
sha256sum --quiet -c SHA256SUMS
echo 'Earlier computational chain through 16 verified against manifest'
