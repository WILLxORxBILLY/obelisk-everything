#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH=.:../discovery-exact:../discovery-budget:../discovery-average:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
: "${OUT:?use output directory printed by verify.sh}"
bash exclude.sh
for f in Exclusion.log Exclusion.lean;do cmp evidence/"$f" "$OUT/$f";done
python3 -B conflict.py |tee "$OUT/conflict.log"
cmp evidence/conflict.log "$OUT/conflict.log"
diff -qr conflicts "$OUT/conflicts"
bash shadow.sh
for f in bridge/*;do if [[ -f "$f" ]];then cmp "$f" "$OUT/$f";fi;done
diff -qr bridge/native "$OUT/bridge/native"
python3 -B decompose.py
cmp evidence/decomposition.json "$OUT/decomposition.json"
echo "PASS five Lean obstructions, minimum repairs, constrained seven-turn counterfactual and exact decomposition"
