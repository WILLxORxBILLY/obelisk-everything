#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
python3 balance.py
python3 pencil.py
python3 displace.py
python3 one.py
python3 generic.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/direct.rs -o "$1/direct32"
"$1/direct32"
lean -j1 -DwarningAsError=true proof/Deletion.lean >proof/Deletion.log
test "$(grep -c 'axioms' proof/Deletion.log)" = 19
echo '19 supporting Lean declarations checked'
python3 checks/fixture.py
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I ../23/source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 11, hold 11, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
