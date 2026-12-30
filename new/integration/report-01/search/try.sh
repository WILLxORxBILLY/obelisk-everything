#!/usr/bin/env bash
# Search only. Never write proposals over verified witnesses.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
work=$(mktemp -d)
echo "$work"
cd "$work"
mkdir certificates
for task in lags neg36 mix pairs twb; do
    python3 -B "$src/$task.py" > "$task.log"
done
python3 -B "$src/exp48.py" twb7.npz
python3 -B "$src/dual37.py" 10 >dual.log
cp dv10.npy initial10.npy
python3 -B "$src/exportd.py" 10 1
python3 -B "$src/better.py" 10 >free.log
python3 -B "$src/exportfree.py" 10 1
python3 -B "$src/allfour.py" 11 >all.log
python3 -B "$src/exportd.py" 11 4
