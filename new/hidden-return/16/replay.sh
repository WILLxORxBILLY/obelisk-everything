#!/bin/sh
# Start in 16. The argument is a fresh absolute directory.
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
python3 experiments.py >checks/atlas.log
cat checks/atlas.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-16.pdf | grep -E '^Pages: +5$'
pdftoppm -png -scale-to 950 atlas/Atlas-16.pdf "$1/plate"
sh checks/extension.sh "$1" >checks/extension.log
cat checks/extension.log
python3 projection.py >checks/projection.log
cat checks/projection.log
LEAN_PATH="$1/lean" lean -j1 -DwarningAsError=true proof/Projection.lean >proof/Projection.log
test "$(grep -c 'axioms' proof/Projection.log)" = 4
sh checks/report.sh "$1"
pdfinfo Report-16.pdf | grep -E '^Pages: +29$'
pdftoppm -png -scale-to 480 Report-16.pdf "$1/report"
