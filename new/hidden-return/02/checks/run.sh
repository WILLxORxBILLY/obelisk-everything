#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
sh checks/native.sh "$1"
lean -DwarningAsError=true proof/Feedback.lean >proof/Feedback.log
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 gates.py
python3 checks/sharp.py
rustc -D warnings -C overflow-checks=yes -O checks/menus.rs -o "$1/menus"
"$1/menus"
python3 design.py
python3 process.py
python3 checks/receipts.py
python3 checks/closure.py
python3 checks/memory.py
