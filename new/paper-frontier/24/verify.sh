#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?absolute Lean 4.36.0 executable}"
: "${NODE_PATH:?absolute node_modules directory}"
t=$(mktemp -d)
mkdir "$t/23" "$t/24";cp ../23/counts.txt "$t/23/";t="$t/24"
export TMPDIR="$t" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS="${OMP_NUM_THREADS:-3}"
echo "Scratch $t"
if test -f SHA256SUMS; then sha256sum --quiet -c SHA256SUMS; fi
(cd ..;python3 -I audit.py)
if [[ "${NATIVE:-1}" = 1 ]];then
  (python3 -I native.py && python3 -I charge/native.py && python3 -I guard/native.py) >"$t/native.log" 2>&1 &
  pid=$!
fi
for x in Sew Minor Guard Cut;do
  "$LEAN36" -DwarningAsError=true "$x.lean" | diff -u "${x,,}.log" -
done
if grep -E 'sorryAx|error:' *.log charge/*.log guard/*.log;then exit 1;fi
cp *.py *.json *.obl *.txt index.in scene.js "$t"
for x in sew moment menus four panel delay; do
  (cd "$t";python3 "$x.py") | diff -u "$x.txt" -
done
for x in tower hadamard menus panels optimal6 optimal7; do cmp "$x.json" "$t/$x.json";done
python3 nativegen.py | diff -u Repair.obl -
python3 emit.py | diff -u charge/Charge.obl -
python3 word.py | diff -u guard/Trace.obl -
python3 minor.py | diff -u Minor.lean -
python3 map.py | diff -u map.svg -
(cd "$t";python3 bundle.py;python3 browser.py .) | diff -u browser.log -
cmp "$t/atlas.html" atlas.html
for x in loop matrix mass delay sensor guard;do cmp "$t/$x.svg" "$x.svg";done
python3 cad.py "$t/replay.step" |diff -u cad.txt -
for x in cap compact lift wave layers front wider cycle fast slide six; do
  g++ -std=c++17 -O3 -march=native -fopenmp "$x.cpp" -o "$t/$x"
done
"$t/compact" 151 check |diff -u positive.txt -
"$t/cap" |diff -u cap.txt -
"$t/cap" 23 |diff -u cap23.txt -
"$t/six" |diff -u six.txt -
python3 slide.py |"$t/slide" |diff -u slide.txt -
python3 slide.py |sed -n "1,90p" |diff -u - <(head -90 slide.txt)
if [[ "${NATIVE:-1}" = 1 ]];then
  wait "$pid" || { tail "$t/native.log";exit 1; }
  grep -E 'certificate statements|inverted judgments' "$t/native.log"
fi
if [[ "${LARGE:-1}" = 1 ]];then
  mkdir "$t"/{129,131,133}
  "$t/compact" 151 |diff -u compact.txt -
  "$t/compact" 153 |diff -u compact153.txt -
  "$t/lift" 155 10 18 |diff -u early155.txt -
  "$t/lift" 155 |diff -u lift155.txt -
  "$t/wave" 131 "$t/131/" |diff -u wave.txt -
  "$t/layers" 131 "$t/131/" |diff -u layers.txt -
  "$t/front" 131 "$t/131/" |diff -u front131.txt -
  "$t/fast" 131 "$t/131/" |diff -u front131.txt -
  "$t/wider" 133 "$t/133/" "$t/129/" |diff -u wider.txt -
  "$t/layers" 129 "$t/129/" |diff -u control129.txt -
  "$t/front" 133 "$t/133/" |diff -u front133.txt -
  mkdir "$t/135"
  "$t/wider" 135 "$t/135/" |diff -u wide135.txt -
  "$t/fast" 135 "$t/135/" |diff -u front135.txt -
  "$t/cycle" 157 10 26 |diff -u cycle157.txt -
fi
if [[ "${INHERITED:-0}" = 1 ]];then
  g++ -std=c++17 -O3 -march=native ../22/twins.cpp -o "$t/twins"
  "$t/twins" |diff -u ../22/twins.txt -
fi
echo "Selected CP24 checks passed"
