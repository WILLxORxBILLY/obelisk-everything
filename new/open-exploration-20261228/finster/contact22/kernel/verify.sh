#!/bin/sh
# Run from this directory with an absolute path to the pinned finster-20261230 folder.
set -eu
: "$1"
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
sha256sum intervals.csv levels.csv shift.csv debit.csv > "$t/inputs"
for n in replay check prepare envelope; do
  python3 -B "$n.py" "$1" > "$t/log"
  cmp "$n.log" "$t/log"
  echo "kernel/$n passed"
done
sha256sum -c "$t/inputs"
lean -j1 Kernel.lean > "$t/log"
cmp lean.log "$t/log"
if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$t/log" Kernel.lean; then exit 1; fi
echo "Kernel.lean $(grep -c 'depends on axioms' "$t/log") printed dependencies"
