#!/bin/sh
set -eu
cd "$(dirname "$0")"
test -x "$B"
export OPENBLAS_NUM_THREADS=1
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
sha256sum --quiet -c data.sha256
for i in trace charts adverse spin native lorentz atlas;do
 (sh "$i/verify.sh" >"$w/$i" && touch "$w/$i.ok") &
done
wait
for i in trace charts adverse spin native lorentz atlas;do
 test -f "$w/$i.ok"
 if test "$i" != atlas;then cmp "$i/verification.log" "$w/$i";fi
 cat "$w/$i"
done
(cd adverse; python3 -B all.py >"$w/all";cmp all.log "$w/all";cat "$w/all")
(cd obstruction;python3 -B check.py >"$w/neg";cmp check.log "$w/neg";cat "$w/neg")
(cd selector;python3 -B check.py >"$w/sel";cmp check.log "$w/sel";cat "$w/sel")
sha256sum --quiet -c data.sha256
echo '183–190 complete.'
