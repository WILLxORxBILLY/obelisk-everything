#!/bin/sh
set -eu
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
src=$(realpath "${1:?Supply the pinned finster-20261230 path}")
python3 -B ../../bridge/endpoint/adapt.py "$src" "$d"
python3 -B "$d/generate.py" "$src/thirteen/kernel_7_50.json" > "$d/coeff"
python3 -B coverage.py > "$d/coverage.csv"
cmp "$d/coverage.csv" coverage.csv
python3 -B ledger.py prepare ledger "$d"
sh ../../residual/proof/build "$d/check" replay.cpp
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-3}
"$d/check" "$d/coeff" "$d/trees" "$d/modes" >"$d/output"
cat "$d/output"
cmp "$d/output" replay.log
