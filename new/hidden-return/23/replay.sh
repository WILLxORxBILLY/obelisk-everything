#!/bin/sh
set -eu
case "${1-}" in /*) ;; *) echo 'Pass a fresh absolute scratch path.' >&2; exit 1;; esac
mkdir "$1"
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
lean --version | grep 'version 4.36.0'
rustc --version
cargo --version
python3 --version
node --version
sha256sum --quiet -c SHA256SUMS
(cd .. && sh checks/prepare.sh "$1") >"$1/dependencies.log" 2>&1
cp -R ../06 ../10 ../21 ../22 "$1/"
(cd "$1/10" && python3 verify.py >checks/hull.log && python3 sharp.py >checks/sharp.log && sha256sum --quiet -c SHA256SUMS)
echo 'CUTOFF certificates and sharp windows replayed'
(cd "$1/22" && sh checks/core.sh "$1" >checks/core.log && sha256sum --quiet -c SHA256SUMS)
echo 'Report 22 core, native programs and relay replayed'
sh checks/core.sh "$1" >checks/core.log
cat checks/core.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-23.pdf | grep -E '^Pages: +6$'
pdftoppm -png -scale-to 850 atlas/Atlas-23.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-23.pdf | grep -E '^Pages: +30$'
pdftoppm -png -scale-to 540 Report-23.pdf "$1/report"
sha256sum --quiet -c SHA256SUMS
echo 'Report 23, kernel, recovery and quantum controls verified'
