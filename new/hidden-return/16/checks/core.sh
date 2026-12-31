#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true proof/Service.lean >proof/Service.log
test "$(grep -c 'axioms' proof/Service.log)" = 8
echo 'Service 8 lemmas checked'
for f in residual receiver aperture checks/audit native_controls;do python3 "$f.py";done
rustc -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/rust16"
"$1/rust16"
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log;then exit 1;fi
