#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?}" "${M:?}" "${BIN:?}"
( cd "$M" && lake env lean "$OLDPWD/Odd.lean" ) | diff -u lean.log -
python3 -IB check.py "$REPO" "$BIN" | diff -u check.log -
echo 'PASS Report 28 • same-formula cuts'
