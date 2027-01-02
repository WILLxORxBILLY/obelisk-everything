#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
sha256sum --quiet -c data.sha256
groups="reserve hinge spectrum insert tail unbounded sharp plates atlas contact"
for g in $groups; do
  (bash "$g/verify.sh" > "$d/${g//\//_}" && touch "$d/${g//\//_}.ok") &
done
wait
for g in $groups; do
  f="$d/${g//\//_}"
  test -e "$f.ok"
  cmp "$g/verification.log" "$f"
  echo "--- $g"
  cat "$f"
done
sha256sum --quiet -c data.sha256
echo '228–234 verification complete.'
