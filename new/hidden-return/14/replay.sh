#!/bin/sh
# Start in 14. The argument is a fresh absolute directory.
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
pdfinfo atlas/Atlas-14.pdf | grep -E '^Pages: +5$'
pdftoppm -png -scale-to 950 atlas/Atlas-14.pdf "$1/plate"
python3 cuts.py >checks/cuts.log
cat checks/cuts.log
sh checks/report.sh "$1"
pdfinfo Report-14.pdf | grep -E '^Pages: +27$'
pdftoppm -png -scale-to 480 Report-14.pdf "$1/report"
lean -j1 -DwarningAsError=true proof/Cuts.lean >proof/Cuts.log
test "$(grep -c 'axioms' proof/Cuts.log)" = 6
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/Cuts.*;then exit 1;fi
echo 'Cuts 6 checked'
python3 checks/endpoint.py >checks/endpoint.log
cat checks/endpoint.log
