set -eu
g++ -O3 -march=native -std=c++20 "$1.cpp" -lgmpxx -lgmp -o "$OUT/$1"
