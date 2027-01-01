#!/bin/sh
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1")
export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
sha256sum -c data.sha256 >/dev/null
sh interval/tube.sh "$o"
sh interval/verify.sh "$o"
sh lower/verify.sh "$o"
sh ../../beal/replay.sh
sh controls.sh "$o"
sha256sum -c data.sha256 >/dev/null
