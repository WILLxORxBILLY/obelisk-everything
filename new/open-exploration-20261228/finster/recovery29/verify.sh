#!/bin/sh
set -eu
cd "$(dirname "$0")"
test -x "$B"
export OPENBLAS_NUM_THREADS=1
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
sha256sum --quiet -c data.sha256
groups="alignment jordan compete restitution native dual atlas"
for i in $groups; do
 (sh "$i/verify.sh" >"$w/$i" && touch "$w/$i.ok") &
done
wait
for i in $groups; do
 test -f "$w/$i.ok"
 cmp "$i/verification.log" "$w/$i"
 cat "$w/$i"
done
sha256sum --quiet -c data.sha256
echo '191–197 complete.'
