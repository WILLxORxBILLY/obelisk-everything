#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -n "$LEAN36"
"$LEAN36" --version | grep '4.36.0'
python3 -I poly.py | diff -u Triple.lean -
tmp=$(mktemp -d)
trap 'rm -f "$tmp/Fresh.olean"; rmdir "$tmp"' EXIT
{
  "$LEAN36" -DwarningAsError=true -o "$tmp/Fresh.olean" Fresh.lean
  LEAN_PATH="$tmp" "$LEAN36" -DwarningAsError=true Triple.lean
  "$LEAN36" -DwarningAsError=true Audit.lean
} | diff -u lean.log -
! grep -q -e sorryAx -e 'error:' lean.log
