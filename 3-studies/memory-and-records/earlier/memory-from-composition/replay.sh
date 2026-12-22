#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
work=$(mktemp -d)
trap 'rm -f "$work/core.log" "$work/counts.log" "$work/copies.log" "$work/verify.log" "$work/lean.log"; rmdir "$work"' EXIT
python3 -B core.py
lean -DwarningAsError=true Core.lean > "$work/core.log"
diff -u core.log "$work/core.log"
python3 -B counts.py > "$work/counts.log"
diff -u counts.log "$work/counts.log"
lean -DwarningAsError=true Copies.lean > "$work/copies.log"
diff -u copies.log "$work/copies.log"
python3 -B verify.py > "$work/verify.log"
diff -u verify.log "$work/verify.log"
lean -DwarningAsError=true Boundary.lean > "$work/lean.log"
diff -u lean.log "$work/lean.log"
echo 'Exact replay and formal proofs passed.'
