#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
python3 rigidity.py
python3 checks/tri.py
python3 bounds.py
python3 checks/independent.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/audit28"
"$1/audit28"
lean -j1 -DwarningAsError=true proof/Port.lean >proof/Port.log
test "$(grep -c 'axioms' proof/Port.log)" = 12
echo 'Twelve Lean declarations checked'
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I ../23/source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 20, hold 20, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
