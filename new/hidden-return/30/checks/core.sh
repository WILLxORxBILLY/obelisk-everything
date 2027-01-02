#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
python3 short.py
python3 carrier.py
python3 weyl.py
python3 shared.py
python3 checks/fixture.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/audit30"
"$1/audit30"
lean -j1 -DwarningAsError=true proof/Frontier.lean >proof/Frontier.log
test "$(grep -c 'axioms' proof/Frontier.log)" = 23
echo 'Twenty-three Lean declarations checked'
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I ../23/source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 20, hold 20, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
