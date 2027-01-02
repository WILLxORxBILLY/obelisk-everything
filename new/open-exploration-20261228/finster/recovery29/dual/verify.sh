#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B check.py
python3 -B cone.py
lean -j1 Scalar.lean >"$w/lean"
cmp "$w/lean" lean.log
cat lean.log
