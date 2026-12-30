#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
# Rebuild the exact earlier tables and checks without changing the baseline.
mkdir -p "$1/recheck"
cp -R ../04 ../05 ../06 "$1/recheck/"
(cd "$1/recheck/06" && sh checks/run.sh "$1" >checks/run.log && sha256sum --quiet -c SHA256SUMS)
echo '06 replay: 27 Lean checks and both original devices match'
sh checks/native.sh "$1"
lean --root=../06/proof -o "$1/lean/Flow.olean" -DwarningAsError=true ../06/proof/Flow.lean >"$1/Flow.log"
cmp "$1/Flow.log" ../06/proof/Flow.log
for m in Audit Recurrent Transport; do
  lean -DwarningAsError=true proof/$m.lean >proof/$m.log
  echo "$m $(grep -c 'axioms' proof/$m.log) checked"
done
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/* native/*lean native/*checked.log; then exit 1; fi
python3 recurrent.py "$1"
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/check07"
"$1/check07" "$1/signs.bin"
python3 transport.py
python3 five.py
python3 experiments.py
python3 checks/variant.py
