#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
sh checks/native.sh "$1"
lean -DwarningAsError=true proof/Cutoff.lean >proof/Cutoff.log
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 compiler.py
python3 experiments.py
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/witness05"
"$1/witness05"
