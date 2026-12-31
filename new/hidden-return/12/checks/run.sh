#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
mkdir "$1/prior12"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 ../11 "$1/prior12/"
(cd "$1/prior12/11" && sh checks/run.sh "$1" >checks/run.log && PYTHONPATH=. python3 checks/price.py >checks/price.log && sha256sum --quiet -c SHA256SUMS)
echo 'Exact baseline 06 through 11 and manifest checks passed'
sh checks/exact.sh "$1" >checks/exact.log
cat checks/exact.log
python3 experiments.py
