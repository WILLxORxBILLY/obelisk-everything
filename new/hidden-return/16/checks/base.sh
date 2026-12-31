#!/bin/sh
set -eu
mkdir "$1/studies16"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 ../11 ../12 ../13 ../14 ../15 "$1/studies16/"
cd "$1/studies16/15"
for part in base core;do sh checks/$part.sh "$1" >checks/$part.log;done
python3 experiments.py >checks/atlas.log
sh checks/extra.sh >checks/extra.log
sha256sum --quiet -c SHA256SUMS
echo 'Earlier computational chain through 15 verified against manifest'
