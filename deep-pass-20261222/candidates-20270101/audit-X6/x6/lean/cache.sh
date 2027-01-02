#!/usr/bin/env bash
# Download Mathlib v4.15.0's prebuilt files; a watchdog stops it if free space on / falls below 4 GB.
set -u
source ../lean/env.sh
cd $X6/lean/proj || exit 1
( while sleep 5; do a=$(df --output=avail -B1G / | tail -1 | tr -d ' '); if [ "$a" -lt 4 ]; then echo "WATCHDOG: free space ${a} GB < 4 GB, stopping"; pkill -f 'cache get'; pkill -f 'lake'; exit 0; fi; done ) &
W=$!
echo "df before: $(df -h / | tail -1)"
s=$(date +%s)
lake exe cache get 2>&1 | tr '\r' '\n' | grep -v '^Downloaded:' | grep -v 'Downloaded: ' | tail -40
ec=${PIPESTATUS[0]}
echo "[cache get exit $ec, $(( $(date +%s) - s )) s]"
kill $W 2>/dev/null
echo "df after: $(df -h / | tail -1)"
ls -la .lake/packages/mathlib/.lake/build/lib/Mathlib.olean
du -sh .lake/packages/mathlib/.lake $MATHLIB_CACHE_DIR 2>/dev/null
