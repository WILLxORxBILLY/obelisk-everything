#!/bin/sh
set -eu
cp -R ../19 "$1/19"
cd "$1/19"
sh checks/core.sh "$1" >checks/core.log
python3 joint.py >checks/joint.log
sha256sum --quiet -c SHA256SUMS
tail -3 checks/core.log
echo '19 core including joint solution verified'
