#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
g++ -std=c++17 -O3 -fopenmp checks/holes.cpp -o "$1/holes33"
OMP_NUM_THREADS=4 "$1/holes33" >"$1/holes.log" & pid=$!
python3 geometry.py
python3 sieve.py
python3 reader.py
python3 orbit.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/direct.rs -o "$1/direct33"
"$1/direct33"
lean -j1 -DwarningAsError=true proof/Slow.lean >proof/Slow.log
test "$(grep -c 'axioms' proof/Slow.log)" = 13
echo '13 supporting Lean declarations checked'
python3 checks/fixture.py
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I ../23/source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 13, hold 13, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
wait "$pid"; cat "$1/holes.log"
