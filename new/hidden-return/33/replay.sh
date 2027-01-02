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
cp -R ../32 "$1/"
for i in 23 24 25 26 27 28 29 30 31;do ln -s "$(cd ../$i && pwd)" "$1/$i";done
(cd "$1/32" && sh checks/core.sh "$1" >checks/core.log && sha256sum --quiet -c SHA256SUMS)
echo "Report 32 core and native controls verified"
sh checks/core.sh "$1" >checks/core.log
cat checks/core.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-33.pdf | grep -E '^Pages: +5$'
pdftoppm -png -scale-to 850 atlas/Atlas-33.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-33.pdf | grep -E '^Pages: +19$'
pdftoppm -png -scale-to 540 Report-33.pdf "$1/report"
sha256sum --quiet -c SHA256SUMS
echo 'Report 33, private trajectories, atlas and native controls verified'
