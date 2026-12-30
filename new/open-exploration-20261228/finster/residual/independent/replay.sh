#!/bin/sh
set -eu
# Run in residual/independent. Argument 1 is the original eleven/kernel_all.json
tmp=$(mktemp -d)
trap 'rm -f "$tmp/probe" "$tmp/tensors"; rmdir "$tmp"' EXIT
python3 -B ../proof/generate.py "$1" > "$tmp/tensors"
g++ -std=c++20 -O3 -march=native -fno-fast-math -ffp-contract=off -frounding-math -fno-math-errno -fopenmp -Wall probe.cpp -o "$tmp/probe"
sha256sum ../proof/core.h ../proof/bound.h ../proof/generate.py
sha256sum < "$tmp/tensors"
python3 -B check.py "$1" "$tmp/tensors" "$tmp/probe" "${2:-cases.txt}"
