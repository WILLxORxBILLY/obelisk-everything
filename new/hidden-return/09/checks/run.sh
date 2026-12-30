#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
mkdir "$1/earlier"
cp -R ../04 ../05 ../06 ../07 ../08 "$1/earlier/"
(cd "$1/earlier/08" && sh checks/run.sh "$1" >checks/run.log && sha256sum --quiet -c SHA256SUMS)
echo 'Exact baseline 06 through 08 and manifest checks passed'
sh checks/exact.sh "$1" >checks/exact.log
cat checks/exact.log
python3 encode.py --test >checks/encoding.log
cat checks/encoding.log
python3 experiments.py
