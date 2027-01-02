#!/bin/bash
# Runs the six programs again and compares with the logs. Needs bash and node. No Python. About 20 seconds.
set -uo pipefail
cd "$(dirname "$0")" || exit 1; T="$(mktemp -d)"; fail=0
sha256sum -c SHA256SUMS --quiet && echo "ok   SHA256SUMS" || { echo "FAIL SHA256SUMS"; fail=1; }
for f in agree weight_attack two_checks carried rounds450 energy; do node "$f.mjs" > "$T/$f.log" & done; wait
for f in agree weight_attack two_checks carried rounds450 energy; do cmp -s "$T/$f.log" "$f.log" && echo "ok   $f.log" || { echo "FAIL $f.log"; fail=1; }; done
rm -rf "$T"; exit $fail
