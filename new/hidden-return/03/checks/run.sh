#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
sh checks/native.sh "$1"
lean -DwarningAsError=true proof/Retention.lean >proof/Retention.log
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 recovery.py
python3 stochastic.py
python3 machines.py
python3 gram.py
python3 realize.py
python3 tape.py
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/independent"
"$1/independent"
python3 panels.py
