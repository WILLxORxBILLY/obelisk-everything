#!/bin/sh
set -eu
export LEAN_PATH="$1/lean" PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
node source/verify.mjs >"$1/packet.json"
node source/reuse-check.mjs >"$1/reuse.json"
cmp "$1/packet.json" source/checks.json
cmp "$1/reuse.json" source/reuse-checks.json
lean -j1 -DwarningAsError=true source/Joint.lean >checks/peer.log
echo 'Pinned packet outputs byte-identical and Joint checked'
for m in Borrow Policy;do lean -j1 -DwarningAsError=true proof/$m.lean >proof/$m.log;done
test "$(cat proof/Borrow.log proof/Policy.log |grep -c axioms)" = 15
echo 'Lean checked 15 new lemmas'
for f in closure budget turns service panel native_controls checks/audit;do python3 "$f.py";done
rustc -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/rust17"
"$1/rust17"
"$1/work/fund/rust/target/debug/obelisk-lang" run source/Merged.obl >"$1/peer17.json"
sh checks/native.sh "$1"
python3 checks/reverse.py "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log;then exit 1;fi
