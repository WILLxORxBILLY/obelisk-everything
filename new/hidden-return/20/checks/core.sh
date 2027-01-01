#!/bin/sh
# From 20 with compiled historical dependencies in the supplied scratch folder.
set -eu
export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C.UTF-8 OPENBLAS_NUM_THREADS=1
for f in coherent-contact-cover mixed-contact-concurrency;do
    node source/$f-replay.js >"$1/$f.json"
    python3 -c 'import json,sys;assert json.load(open(sys.argv[1]))==json.load(open(sys.argv[2]))' source/$f-replay.json "$1/$f.json"
    echo "$f replay matches archived JSON"
done
lean -j1 -DwarningAsError=true proof/Closure.lean > proof/Closure.log
test "$(grep -c axioms proof/Closure.log)" = 11
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom |^opaque |native_decide' proof/*;then exit 1;fi
echo '11 Lean declarations checked'
python3 contact.py
python3 fixed.py >checks/fixed.log
python3 packet.py
python3 bridge.py
rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/audit.rs -o "$1/audit20"
"$1/audit20"
python3 native.py "$1" >checks/native.log
cat checks/native.log
sh checks/verify.sh "$1"
if grep -nE 'sorryAx|\bsorry\b|\badmit\b' native/CounterChecked.lean native/Counter.checked.log;then exit 1;fi
