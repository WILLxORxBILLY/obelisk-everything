#!/usr/bin/env bash
set -euo pipefail
src=$(pwd)
t=$(mktemp -d)
trap 'rm -f "$t"/{four,eight,sectors,lists,graph,early,direct,four.txt,eight.txt,hits,sec,list}; rmdir "$t"' EXIT
cd "$t"
for f in four eight sectors lists graph early direct; do
 if [[ $f == early ]]; then
   g++ -O3 -march=native -std=c++20 -DEARLY "$src/graph.cpp" -o early
 else
   g++ -O3 -march=native -std=c++20 "$src/$f.cpp" -o "$f"
 fi
done
./four >four.txt
./eight >eight.txt
./sectors <eight.txt >sec
wc -l hits sec
./lists >list
sha256sum hits eight.txt sec list
./graph <list
./early <list
./direct <list
