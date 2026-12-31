#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
mkdir "$1/history13b"
cp -R ../04 ../05 ../06 ../07 ../08 ../09 ../10 ../11 ../12 "$1/history13b/"
(cd "$1/history13b/12" && sh checks/run.sh "$1" >checks/run.log && sh checks/overlap.sh "$1" >checks/overlap.log && sha256sum --quiet -c SHA256SUMS)
echo '06 through 12 computational checks, with manifest comparison, passed'
