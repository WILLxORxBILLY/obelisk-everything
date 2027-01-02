#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B check.py
lean -j1 Payments.lean >"$w/L"
cmp "$w/L" lean.log
cat lean.log
