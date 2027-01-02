#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
python3 solver.py
python3 channel.py
python3 tomography.py
python3 checks/transfer.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/cross.rs -o "$1/cross31"
"$1/cross31"
lean -j1 -DwarningAsError=true proof/Contrast.lean >proof/Contrast.log
test "$(grep -c 'axioms' proof/Contrast.log)" = 22
echo '22 Lean declarations checked'
python3 checks/fixture.py
python3 checks/native.py "$1"
sh checks/cert.sh "$1"
python3 -I ../23/source/obl_eval2.py native >checks/alternate.log
grep 'TOTAL evaluated 8, hold 8, do not hold 0, skipped 0' checks/alternate.log
if grep -nE 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*Checked.lean native/*checked.log;then exit 1;fi
