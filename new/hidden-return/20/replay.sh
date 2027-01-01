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
(cd .. && sh checks/prepare.sh "$1") >"$1/dependencies.log" 2>&1
sh checks/base.sh "$1" >checks/base.log
cat checks/base.log
sh checks/core.sh "$1" >checks/core.log
cat checks/core.log
sh checks/shift.sh "$1" >checks/shift.log
cat checks/shift.log
sh checks/stock.sh "$1" >checks/stock.log
cat checks/stock.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-20.pdf | grep -E '^Pages: +7$'
pdftoppm -png -scale-to 950 atlas/Atlas-20.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-20.pdf | grep -E '^Pages: +33$'
pdftoppm -png -scale-to 560 Report-20.pdf "$1/report"
