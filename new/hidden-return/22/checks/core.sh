#!/bin/sh
set -eu
python3 mount.py
python3 relay.py
python3 bypass.py >checks/bypass.log
python3 pricing.py
python3 read.py
python3 clock22.py
rustc --edition=2021 -C overflow-checks=yes -D warnings -O checks/audit.rs -o "$1/audit22"
"$1/audit22"
lean -j1 -DwarningAsError=true proof/Bound.lean > proof/Bound.log
test "$(grep -c axioms proof/Bound.log)" = 10
lean -j1 -DwarningAsError=true proof/Return.lean > proof/Return.log
test "$(grep -c axioms proof/Return.log)" = 3
echo "13 Lean declarations checked"
python3 native.py "$1"
sh checks/cert.sh "$1"
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom |^opaque |native_decide' proof/* native/BoundChecked.lean native/Bound.checked.log;then exit 1;fi
