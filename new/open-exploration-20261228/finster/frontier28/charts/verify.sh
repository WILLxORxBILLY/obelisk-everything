#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp *.py blocks.json "$w/"
src="$PWD"
cd "$w"
for f in extra check independent; do
  python3 -B "$f.py" >"$f.log"
  cmp "$src/$f.log" "$f.log"
done
cmp ledger.csv "$src/ledger.csv"
sed '2d' ledger.csv >missing.csv
if python3 -B independent.py missing.csv >err 2>&1;then exit 1;fi
grep -q AssertionError err
cat extra.log independent.log
echo 'Missing cell rejected, all 30699 matched'
