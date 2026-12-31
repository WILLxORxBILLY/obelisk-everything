#!/bin/sh
# Start in 13. The argument is a fresh absolute directory.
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
sh checks/service.sh "$1" >checks/service.log
cat checks/service.log
python3 experiments.py >checks/atlas.log
cat checks/atlas.log
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-13.pdf | grep -E '^Pages: +6$'
pdftoppm -png -scale-to 950 atlas/Atlas-13.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-13.pdf | grep -E '^Pages: +32$'
pdftoppm -png -scale-to 480 Report-13.pdf "$1/report"
lean -j1 -DwarningAsError=true proof/Orbit.lean >proof/Orbit.log
test "$(grep -c 'axioms' proof/Orbit.log)" = 7
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/Orbit.*;then exit 1;fi
echo 'Orbit 7 checked'
python3 checks/cells.py
