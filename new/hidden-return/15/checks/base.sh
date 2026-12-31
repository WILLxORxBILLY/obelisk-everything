#!/bin/sh
set -eu
mkdir "$1/studies"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 ../11 ../12 ../13 ../14 "$1/studies/"
cd "$1/studies/14"
for part in base core;do sh checks/$part.sh "$1" >checks/$part.log;done
python3 experiments.py >checks/atlas.log
python3 cuts.py >checks/cuts.log
sed -n '/^lean -j1.*Cuts/,$p' replay.sh | sh
sha256sum --quiet -c SHA256SUMS
echo 'Earlier computational chain through 14 verified against manifest'
