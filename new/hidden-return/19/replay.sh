#!/bin/sh
# Start in 19. The argument is a fresh absolute directory.
set -eu
case "${1-}" in /*) ;; *) echo 'Pass a fresh absolute scratch path.' >&2; exit 1;; esac
mkdir "$1"
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8
lean --version | grep 'version 4.36.0'
rustc --version
cargo --version
python3 --version
(cd .. && sh checks/prepare.sh "$1") >"$1/dependencies.log" 2>&1
sh checks/base.sh "$1" >checks/base.log
cat checks/base.log
sh checks/core.sh "$1" >checks/core.log
cat checks/core.log
python3 joint.py >checks/joint.log
cat checks/joint.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-19.pdf | grep -E '^Pages: +6$'
pdftoppm -png -scale-to 950 atlas/Atlas-19.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-19.pdf | grep -E '^Pages: +29$'
pdftoppm -png -scale-to 560 Report-19.pdf "$1/report"
