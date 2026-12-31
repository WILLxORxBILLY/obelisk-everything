#!/usr/bin/env bash
export LC_ALL=C
set -euo pipefail
cd "$(dirname "$0")"
log=$(mktemp)
trap 'rm -f "$log"' EXIT
for f in *.lean; do
  "${LEAN:-lean}" -DwarningAsError=true "$f" | tee -a "$log"
done
if grep -E 'sorryAx|native_decide|implemented_by|^axiom ' "$log" *.lean; then exit 1; fi
diff -u axioms.txt "$log"
