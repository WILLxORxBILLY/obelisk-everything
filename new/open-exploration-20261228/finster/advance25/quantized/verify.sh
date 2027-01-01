#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp coins.py read.py "$w/"
(cd "$w";python3 -B coins.py >replay.log;python3 -B read.py >read.log)
for f in examples.csv decoder.json replay.log read.log;do cmp "$w/$f" "$f";done
cat read.log
