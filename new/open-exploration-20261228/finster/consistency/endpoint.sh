#!/bin/sh
# Recheck the original partial set. Its expected exit code is meaningful only
# in conjunction with the byte match and the complementary coverage test.
set -eu
cd "$(dirname "$0")"
src=$(realpath "${1:?Supply the pinned finster-20261230 path}")
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-3}
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
(
 cd ../bridge/endpoint
 python3 -B adapt.py "$src" "$tmp"
 python3 -B ledger.py prepare ledger "$tmp"
 cd "$tmp"
 python3 -B generate.py "$src/thirteen/kernel_7_50.json" > coeff
 sh build replay replay.cpp
 code=0
 ./replay coeff trees modes > output || code=$?
 test "$code" = 1
)
cmp "$tmp/output" ../bridge/endpoint/upper.log
cat "$tmp/output"
sh bulk/replay.sh "$src"
python3 -B coverage.py
echo 'Upper endpoint union replay passed.'
