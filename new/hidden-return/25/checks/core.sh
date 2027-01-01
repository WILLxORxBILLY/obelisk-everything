#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
python3 attain.py
python3 checks/independent.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/audit25"
"$1/audit25"
lean -j1 -DwarningAsError=true proof/Attain.lean >proof/Attain.log
test "$(grep -c 'axioms' proof/Attain.log)" = 11
echo 'Eleven Lean declarations checked'
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I ../23/source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 22, hold 22, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
