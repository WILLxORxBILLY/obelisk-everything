#!/usr/bin/env bash
set -euo pipefail
src=$(pwd)
parent=$(cd ../sparse-deletion && pwd)
t=$(mktemp -d)
trap 'rm -f "$t"/{four,eight,sectors,lists,base.hpp,generate,prefix,four.txt,eight.txt,hits,sec,list,low}; rmdir "$t"' EXIT
cd "$t"
for f in four eight sectors lists; do
  g++ -O3 -march=native -std=c++20 "$parent/$f.cpp" -o "$f"
done
./four >four.txt
./eight >eight.txt
./sectors <eight.txt >sec
./lists >list
sed '/^int main()/,$d' "$parent/graph.cpp" > base.hpp
g++ -O3 -march=native -std=c++20 "$src/low.cpp" -o generate
g++ -O3 -march=native -std=c++20 -iquote "$t" "$src/prefix.cpp" -o prefix
./generate >low
wc -l low
sha256sum low list
./prefix <list
