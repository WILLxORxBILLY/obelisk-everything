#!/bin/sh
# Usage: sh verify.sh /path/to/mathlib4, with the pinned lean on PATH
set -eu
cd "$(dirname "$0")"
math=$(cd "$1" && pwd)
pin=fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(git -C "$math" rev-parse HEAD)" = "$pin"
lean --version | grep -F '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9'
echo "mathlib $pin"
export LEAN_PATH="$math/.lake/build/lib/lean"
for d in "$math"/.lake/packages/*/.lake/build/lib/lean; do
  export LEAN_PATH="$LEAN_PATH:$d"
done
if grep -Ew 'sorry|admit|unsafe|axiom|native_decide|run_cmd' History.lean; then
  exit 1
fi
out=$(lean -j2 -DwarningAsError=true History.lean)
printf '%s\n' "$out" | diff -u History.log -
test "$(grep -c '^#print axioms' History.lean)" = 7
test "$(grep -Ec 'depends on axioms: \[propext, (Classical.choice, )?Quot.sound\]$' History.log)" = 7
echo "History.lean passed with 7 matching reports"
