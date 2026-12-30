#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
sh checks/native.sh "$1"
lean -DwarningAsError=true proof/Partial.lean > proof/Partial.log
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 plans.py
python3 controls.py
python3 ledgers.py
python3 streams.py
python3 endpoint.py
python3 paths.py
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/partial"
"$1/partial"
