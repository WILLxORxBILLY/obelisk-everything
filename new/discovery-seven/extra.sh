set -euo pipefail
cd "$(dirname "$0")"
export OUT=$(mktemp -d)
python3 -B rotor.py
cmp evidence/regulator.json "$OUT/regulator.json"
lean Rotor.lean |cmp evidence/rotorLean.log -
