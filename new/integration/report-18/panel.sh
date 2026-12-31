#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export PYTHONPATH="..:${PYTHONPATH:-}"
: "${B:?Set B to the pinned obelisk-lang executable}"
export B
(cd packet
 node reuse-check.mjs | diff -u reuse-checks.json -
 node verify.mjs | diff -u checks.json -
 node quadratic-check.mjs | diff -u quadratic-checks.json -
)
echo 'Peer checks matched · 72909559 (reuse, aperture) and 6908bc54 (split)'
lean --version
lean -j2 -DwarningAsError=true Panel.lean
python3 -B echo.py
python3 -B native18.py
