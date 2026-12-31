#!/bin/sh
set -eu
mkdir "$1/prior14"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 ../11 ../12 ../13 "$1/prior14/"
cd "$1/prior14/13"
for part in base core service;do sh checks/$part.sh "$1" >checks/$part.log;done
python3 experiments.py >checks/atlas.log
sed -n '/^lean -j1.*Orbit/,$p' replay.sh |sh
sha256sum --quiet -c SHA256SUMS
echo 'Prior chain through 13 with manifest comparison passed'
