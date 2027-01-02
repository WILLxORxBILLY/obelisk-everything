#!/bin/bash
# Usage: leancheck.sh <path-to-.lean-file-inside-lean-test>
# Runs `lake env lean` on one file, at most 4 at a time (26 GB RAM machine).
# Also prints axioms for any `#print axioms` lines the file contains.
set -u
FILE="$1"
ROOT="$HOME/exports/obelisk-research-20261011/lean-test"
LOCKDIR="$HOME/exports/obelisk-research-20261011/deep-pass/tools/locks"
mkdir -p "$LOCKDIR"
export PATH="$HOME/.elan/bin:$PATH"
SLOT=""
while [ -z "$SLOT" ]; do
  for i in 1 2 3 4; do
    if mkdir "$LOCKDIR/slot-$i" 2>/dev/null; then SLOT="$LOCKDIR/slot-$i"; break; fi
  done
  [ -z "$SLOT" ] && sleep 5
done
trap 'rmdir "$SLOT" 2>/dev/null' EXIT INT TERM
cd "$ROOT" || exit 2
perl -e 'alarm shift; exec @ARGV' 900 lake env lean "$FILE" 2>&1
STATUS=$?
echo "EXIT_STATUS=$STATUS"
exit $STATUS
