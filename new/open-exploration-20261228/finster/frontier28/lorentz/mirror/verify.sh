#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for i in cover double reader;do
 g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all "$i.cpp" -o "$w/$i"
 if [ "$i" != reader ];then
   "$w/$i" >"$w/bits" 2>"$w/log"
   cmp "$w/log" "$i.log"
   gzip -dc "$i.bits.gz" >"$w/expected"
   cmp "$w/expected" "$w/bits"
   cat "$w/log"
 else
   "$w/reader"
 fi
done
