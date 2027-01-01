#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
python3 stock.py
python3 shift.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/audit23"
python3 checks/finite.py "$1"
lean -j1 -DwarningAsError=true proof/History.lean >proof/History.log
test "$(grep -c 'axioms' proof/History.log)" = 9
echo 'Nine Lean declarations checked'
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 24, hold 24, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
