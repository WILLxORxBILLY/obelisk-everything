#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
for p in Contact Routing Binding;do lean -j1 -o "$1/lean/$p.olean" source/$p.lean >checks/$p.log;done
lean -j1 -DwarningAsError=true proof/Root.lean >proof/Root.log
test "$(grep -c 'axioms' proof/Root.log)" = 10
echo 'Contact, Routing and Binding checked. Ten new Lean lemmas.'
(python3 bank.py;python3 frontier.py;python3 prices.py) >checks/price.log
cat checks/price.log
rustc -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/rust18"
"$1/rust18"
python3 controls.py
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
python3 checks/audit.py
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log;then exit 1;fi
