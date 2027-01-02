set -eu
g++ -std=c++20 -O3 -march=native prune.cpp -o "$OUT/prune"
cd "$OUT"
./prune <input >six.ids 2>prune.log
cat prune.log
wc -l six.ids
awk '$1=="excluded"{skip[$2]=1;next} FILENAME=="reference" && !($1 in skip)' prune.log reference >initial
