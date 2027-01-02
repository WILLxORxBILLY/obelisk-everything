#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp generate.py audit.py Replay.lean "$w"
(cd "$w"
python3 -B generate.py > generate.log
python3 -B audit.py > audit.log
sed '2d' ledger.csv > cut.csv
if python3 -B audit.py cut.csv >short.log 2>&1; then exit 1;fi
grep -q AssertionError short.log
lean -j1 Replay.lean > lean.log)
for p in generate.log audit.log ledger.csv lean.log;do cmp "$w/$p" "$p";done
cat generate.log audit.log
echo 'Short ledger rejected and Lean matched'
