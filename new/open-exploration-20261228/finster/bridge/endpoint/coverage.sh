#!/bin/sh
# The global check is intentionally nonzero while any pair is open.
set -eu
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-3}
src=$(realpath "${1:?pass pinned finster-20261230}")
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
python3 -B adapt.py "$src" "$work"
case ${2:-upper} in
 lower) (cd ../../residual/proof && sh replay.sh "$src/eleven/kernel_all.json");;
 radii) (cd ../../band && python3 -B radii.py "$work/shift.json");;
 upper)
    python3 -B ledger.py prepare ledger "$work"
    code=0
    (cd "$work" && python3 -B generate.py "$src/thirteen/kernel_7_50.json" >coeff &&
     sh build replay replay.cpp && ./replay coeff trees modes) >"$work/log" || code=$?
    cat "$work/log"
    cmp upper.log "$work/log"
    test "$code" = 1
    echo 'Partial replay matched. Global upper comparison unproved.' >&2
    exit 1;;
 *) exit 2;;
esac
