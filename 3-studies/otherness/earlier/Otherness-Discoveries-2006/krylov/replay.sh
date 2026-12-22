#!/bin/sh
# Run from the folder containing replay.sh. Pass a local Git repository
# containing the pinned commit to additionally verify its certificate data.
set -eu
base=$(pwd)
if [ "$#" -gt 0 ]; then repo=$(cd "$1" && pwd); fi
out=$(mktemp -d "$base/.replay.XXXXXXXX")
trap 'rm -rf "$out"' EXIT
cd "$out"
for prime in 1000003 1000033; do
    c++ -O3 -std=c++17 -DMODULUS="$prime" "$base/verify.cpp" -o verify
    ./verify 25 > rank-test.tsv
    cmp "minors-$prime.tsv" "$base/minors-$prime.tsv"
    case "$prime" in
      1000003) cmp rank-test.tsv "$base/rank.tsv" ;;
      1000033) cmp rank-test.tsv "$base/rank2.tsv" ;;
    esac
    echo "PASS n=2..25, modulus $prime, both ranks and both minors"
done
if [ "$#" -gt 0 ]; then
    python3 "$base/sources.py" "$repo" > sources.tsv
    cmp sources.tsv "$base/sources.tsv"
    python3 "$base/packed.py" "$repo" > certificates.tsv
    cmp certificates.tsv "$base/certificates.tsv"
    echo "PASS source hashes and packed polynomial identities n=5..10"
fi
