#!/bin/sh
set -eu
python3 install.py
python3 experiment.py
python3 resident.py
python3 repair.py
python3 joint.py
rustc --edition=2021 -C overflow-checks=yes -D warnings -O checks/audit.rs -o "$1/audit21"
"$1/audit21"
lean -j1 -DwarningAsError=true proof/Stock.lean > proof/Stock.log
test "$(grep -c axioms proof/Stock.log)" = 12
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom |^opaque |native_decide' proof/*;then exit 1;fi
echo 'Twelve Lean declarations checked'
python3 checks/tiny.py
python3 native.py "$1"
sh checks/cert.sh "$1"
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom ' native/AnchorChecked.lean native/Anchor.checked.log;then exit 1;fi
