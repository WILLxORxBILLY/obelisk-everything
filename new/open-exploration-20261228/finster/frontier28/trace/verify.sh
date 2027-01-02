#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B check.py >"$w/check"
cmp check.log "$w/check"
python3 -B verify.py >"$w/verify"
cmp verify.log "$w/verify"
sed '2d' ledger.csv >"$w/cut"
if python3 -B verify.py "$w/cut" >"$w/err" 2>&1; then exit 1;fi
grep -q AssertionError "$w/err"
lean -j1 Transfer.lean >"$w/lean"
cmp lean.log "$w/lean"
cat check.log verify.log
echo 'Removed coefficient rejected. Lean matched.'
