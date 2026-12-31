#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
mkdir "$1/history"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 "$1/history/"
(cd "$1/history/09" && sh checks/run.sh "$1" >checks/run.log && sha256sum --quiet -c SHA256SUMS)
echo 'Exact baseline 06 through 09 and manifest checks passed'
sh checks/exact.sh "$1" >checks/exact.log
cat checks/exact.log
python3 experiments.py
