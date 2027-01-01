#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp ../../Protected.lean "$tmp"/
(cd "$tmp"; lean -j2 -DwarningAsError=true -o Protected.olean Protected.lean) | diff -u ../../logs/Protected.log -
LEAN_PATH="$tmp" lean -j2 -DwarningAsError=true Defect.lean | diff -u Defect.log -
echo 'PASS unrestricted bank divisibility and odd-defect bound'
