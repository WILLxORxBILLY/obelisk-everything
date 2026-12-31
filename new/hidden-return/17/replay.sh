#!/bin/sh
# Start in 17. The argument is a fresh absolute directory.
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
python3 seam.py >checks/seam.log
cat checks/seam.log
lean -j1 -DwarningAsError=true proof/Seam.lean >proof/Seam.log
python3 infer.py >checks/infer.log
cat checks/infer.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-17.pdf |grep -E '^Pages: +5$'
pdftoppm -png -scale-to 950 atlas/Atlas-17.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-17.pdf |grep -E '^Pages: +31$'
pdftoppm -png -scale-to 480 Report-17.pdf "$1/report"
