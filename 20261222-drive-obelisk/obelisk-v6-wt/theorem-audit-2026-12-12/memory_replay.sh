#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 memory_check.py | diff -u memory_check.txt -
run_local_checks() {
  local file
  for file in "$@"; do
    echo "$file"
    (cd "../$(dirname "$file")" && python3 "$(basename "$file")")
  done
}
test -s ../kappa-counterexample/deletions.json
test -s ../kappa-counterexample/encodings.json
run_local_checks kappa-counterexample/{audit,device,certify}.py order-rank/curve.py witness-frontier/reciprocal.py measurement-memory/independent.py persistent-memory/resolution.py | diff -u memory_replays.txt -
run_local_checks {return-from-otherness,invariant-of-replay,persistence-from-otherness,minimality-from-otherness}/verify.py witness-{scalar/gate_check,composition/raw_check}.py measurement-memory/Quantum/check.py | diff -u memory_verify.txt -
echo "All three log comparisons passed."
