#!/usr/bin/env bash
set -euo pipefail
: "${REPO:?git source}" "${BIN:?native CLI}" "${SWIFTC:?Swift compiler}"
(cd ../../dynamic23/finite; python3 -IB root.py "$REPO" "$SWIFTC" |diff -u root.log -)
echo 'PASS historical solver and Report 23 prefix witnesses'
python3 -IB prep.py "$BIN" |diff -u prep.log -
python3 -IB solver.py "$REPO" "$SWIFTC" |diff -u solver.log -
echo 'PASS 30 native questions and reversals, 44-history repair, 16-state closure'
python3 -IB discover.py "$BIN" |diff -u discover.log -
python3 -IB finite.py |diff -u finite.log -
echo 'PASS 60 sign functions, both build budgets and reversals, emitted gates, 29 Lean checks'
