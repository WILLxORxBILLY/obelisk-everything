#!/bin/sh
set -eu
cd "$(dirname "$0")"
python=${PYTHON:-python3}
compiler=${CXX:-c++}
# Isolate regenerated predictions from the committed records.
trial=$(mktemp -d)
cp decode.py fem.cpp gram.py judge.py predict.py run_instrument.py "$trial/"
mkdir "$trial/public" "$trial/sealed"
cp public/reference.csv public/commitment.txt "$trial/public/"
cp sealed/key.json "$trial/sealed/"
cd "$trial"
"$compiler" -O3 -std=c++17 -ffp-contract=off fem.cpp -o fem
for grid in primary repeat; do
  "$python" run_instrument.py "$grid"
  "$python" predict.py "$grid"
  "$python" judge.py "$grid"
done
"$python" judge.py primary --reveal
