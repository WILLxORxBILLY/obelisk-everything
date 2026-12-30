#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
sh checks/native.sh "$1"
lean --root=../05/proof -DwarningAsError=true -o "$1/lean/Cutoff.olean" ../05/proof/Cutoff.lean >proof/Original.log
lean --root=proof -o "$1/lean/OneWait.olean" -DwarningAsError=true proof/OneWait.lean >proof/OneWait.log
lean -DwarningAsError=true proof/Flow.lean >proof/Flow.log
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 audit.py "$1"
python3 binary.py
python3 decide.py
python3 experiments.py
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/witness06"
"$1/witness06" "$1"
