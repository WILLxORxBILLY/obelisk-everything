#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
export LEAN_PATH="$1/lean"
sh checks/native.sh "$1"
for m in Return Flow; do
    lean -DwarningAsError=true "proof/$m.lean" > "proof/$m.log"
done
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/control"
"$1/control"
python3 experiment.py
python3 networks.py
python3 checks/order.py
python3 checks/operators.py
