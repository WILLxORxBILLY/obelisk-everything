#!/bin/sh
# Start in 10. The argument is a fresh absolute directory.
set -eu
case "${1-}" in /*) ;; *) echo 'Pass a fresh absolute scratch path.' >&2; exit 1;; esac
mkdir "$1"
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8
lean --version | grep 'version 4.36.0'
rustc --version
cargo --version
python3 --version
(cd .. && sh checks/prepare.sh "$1") >"$1/dependencies.log" 2>&1
sh checks/run.sh "$1" >checks/run.log
cat checks/run.log
PYTHONPATH=. python3 checks/length.py >checks/length.log
cat checks/length.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-10.pdf | grep -E '^Pages: +6$'
pdftoppm -png -scale-to 950 atlas/Atlas-10.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-10.pdf | grep -E '^Pages: +21$'
pdftoppm -png -scale-to 480 Report-10.pdf "$1/report"
