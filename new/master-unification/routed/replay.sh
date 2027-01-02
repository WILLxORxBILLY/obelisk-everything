#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
if test "$#" -eq 0; then
  bin="$d/bin"
  bash ../native/build.sh "$(git rev-parse --show-toplevel)" "$bin"
else
  bin=$(cd "$1" && pwd)
fi
python3 -c 'import sys,numpy,sympy;print(sys.version,numpy.__version__,sympy.__version__)'
node --version
git --version
lean --version
set -x
lean -DwarningAsError=true Logged.lean | diff logs/lean.log -
python3 discover.py "$bin" "$d/gen" | diff logs/discovery.log -
python3 transport.py "$d/gen" | diff logs/transport.log -
diff -r generated "$d/gen"
(
 cd native
 lean -DwarningAsError=true Route.lean | diff lean.log -
 python3 -IB route.py "$bin" "$d" | diff replay.log -
 cmp Route.obl "$d/Route.obl"
)
(
 cd branches
 python3 ledger.py --check
 bash closing.sh | diff closing.log -
 python3 audit.py "$bin/obelisk-lang" | diff audit.log -
 lean -DwarningAsError=true Record.lean | diff Record.log -
 cd late
 python3 check.py "$bin/obelisk-lang" | diff test.log -
 python3 spectrum.py | diff sharp.log -
)
(
 cd december
 bash lean.sh | diff lean.log -
 python3 loss.py "$bin/obelisk-lang" | diff loss.log -
 python3 scanner.py | diff scanner.log -
 if test "${CENSUS:-1}" = 1; then
   python3 census.py | diff census.log -
 fi
)
set +x
echo 'PASS • Master II mathematics, native positives and negatives, branches, December and Lean'
