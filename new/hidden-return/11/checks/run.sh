#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
mkdir "$1/archive"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 "$1/archive/"
(cd "$1/archive/10" && sh checks/run.sh "$1" >checks/run.log && PYTHONPATH=. python3 checks/length.py >checks/length.log && sha256sum --quiet -c SHA256SUMS)
echo 'Exact baseline 06 through 10 and manifest checks passed'
sh checks/exact.sh "$1" >checks/exact.log
cat checks/exact.log
python3 experiments.py
