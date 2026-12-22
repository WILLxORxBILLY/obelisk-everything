#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 inventory.py > inventory.log
bash lean.sh Orbit.lean > Orbit.log
bash lean.sh All.lean > axioms.log
if grep -E 'sorryAx|native_decide|Lean.ofReduceBool' Orbit.log axioms.log; then exit 1; fi
RECOVERY_FILE="$PWD/ObeliskRecovery.olean" bash replay.sh All.lean > All.log
bash check.sh
