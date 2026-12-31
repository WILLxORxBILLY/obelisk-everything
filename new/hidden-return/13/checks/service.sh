#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Forecast.lean >proof/Forecast.log
test "$(grep -c 'axioms' proof/Forecast.log)" = 6
echo "Forecast 6 checked"
python3 service.py
python3 checks/make.py
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log;then exit 1;fi
