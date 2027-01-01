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
cp -R ../20 "$1/20"
cp -R ../19 "$1/19"
(cd "$1/20" && sh checks/core.sh "$1" > checks/core.log && sh checks/shift.sh "$1" >checks/shift.log && sh checks/stock.sh "$1" >checks/stock.log && sha256sum --quiet -c SHA256SUMS)
echo 'Both coherent proofs, prior native controls, shifts and positive stock replayed'
sh checks/core.sh "$1" >checks/core.log
cat checks/core.log
python3 model.py "$1/geometry" >checks/cad.log
cat checks/cad.log
python3 checks/geometry.py "$1/geometry"
python3 build.py
python3 plates.py
python3 checks/browser.py "$1" >checks/browser.log
cat checks/browser.log
pdfinfo atlas/Atlas-21.pdf | grep -E '^Pages: +6$'
pdftoppm -png -scale-to 950 atlas/Atlas-21.pdf "$1/plate"
sh checks/report.sh "$1"
pdfinfo Report-21.pdf | grep -E '^Pages: +18$'
pdftoppm -png -scale-to 580 Report-21.pdf "$1/report"
python3 film.py "$1" keyframes
test "$(ffprobe -v error -select_streams v -count_frames -show_entries stream=nb_read_frames -of default=nokey=1:noprint_wrappers=1 atlas/Flight-21.mp4)" = 864
echo 'Seven new keyframes rendered and 864 movie frames decoded'
sha256sum --quiet -c SHA256SUMS
echo '21 core, CAD, atlas and article verified'
