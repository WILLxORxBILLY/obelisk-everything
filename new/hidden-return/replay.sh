#!/bin/sh
# Usage from this directory in the historical repository. Argument is a fresh absolute scratch path.
set -eu
case "${1-}" in /*) ;; *) echo 'Pass a fresh absolute scratch directory.' >&2; exit 1;; esac
mkdir "$1"
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C.UTF-8
lean --version | grep 'version 4.36.0'
rustc --version
cargo --version
python3 --version
sh checks/prepare.sh "$1" >checks/dependencies.log 2>&1
sh checks/run.sh "$1" >checks/run.log
cat checks/run.log
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-01.pdf | grep -E '^Pages: +5$'
pdftoppm -png -scale-to 950 atlas/Atlas-01.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-01.pdf | grep Pages
pdftoppm -png -scale-to 440 Report-01.pdf "$1/report"
