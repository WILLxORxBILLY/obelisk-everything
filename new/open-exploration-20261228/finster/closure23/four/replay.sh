#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export OPENBLAS_NUM_THREADS=1
ulimit -s 32768
g++ -std=c++20 -O3 -Wall -Wextra -Werror cover.cpp -o "$work/cover"
g++ -std=c++20 -O3 -Wall -Wextra -Werror read.cpp -o "$work/read"
cp weight.csv "$work/original"
python3 -B source.py "$work/b"
cmp weight.csv "$work/original"
"$work/read" ledger <"$work/b"
python3 -B poly.py "$work/a"
cmp "$work/a" "$work/b"
"$work/cover" "$work/new" <"$work/a"
cmp "$work/new" ledger
# A single missing byte must fail the replay.
head -c -1 ledger >"$work/short"
ulimit -c 0
if ("$work/read" "$work/short" <"$work/b") >/dev/null 2>&1; then exit 1;fi
echo "matched tree and rejected truncation"
