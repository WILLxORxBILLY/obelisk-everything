#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
cp ../../../Protected.lean ../../bank24/Defect.lean "$d"
(cd "$d"; lean -j2 -DwarningAsError=true -o Protected.olean Protected.lean) |diff -u ../../../logs/Protected.log -
(cd "$d"; LEAN_PATH=. lean -j2 -DwarningAsError=true -o Defect.olean Defect.lean) |diff -u ../../bank24/Defect.log -
LEAN_PATH="$d" lean -j2 -DwarningAsError=true Slice.lean |diff -u Slice.log -
echo 'PASS general slice lower bound, polar and paired mask tests'
