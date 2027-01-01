#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 solve.py > "$tmp/panels.json"
cmp panels.json "$tmp/panels.json"
python3 check.py > "$tmp/check.log"
cmp check.log "$tmp/check.log"
cat check.log
