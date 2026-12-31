#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Budget.lean >proof/Budget.log
test "$(grep -c 'axioms' proof/Budget.log)" = 10
echo "Budget 10 checked"
rustc -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/rust13"
python3 checks/stream.py >"$1/raw.dat"
"$1/rust13" <"$1/raw.dat"
python3 pairs.py
python3 predict.py
python3 calibrate.py
python3 support.py
python3 mixed.py
python3 four.py
