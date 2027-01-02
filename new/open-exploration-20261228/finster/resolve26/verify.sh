#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
test -x "$B"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
if test -f data.sha256; then sha256sum --quiet -c data.sha256; fi
if test "${1:-new}" = full; then
 sh ../advance25/verify.sh "$(realpath "$2")" >"$w/parent"
 cmp ../advance25/verification.log "$w/parent"
fi
(cd ../frontier24/beal; python3 -B native.py)
(cd charged
 python3 -B bank.py >"$w/bank";cmp bank.log "$w/bank";cat "$w/bank"
 python3 -B compass.py >"$w/compass";cmp compass.log "$w/compass";cat "$w/compass")
(cd round;python3 -B verify.py >"$w/round";cmp verify.log "$w/round";cat "$w/round")
sh subcheck.sh
sh boost/verify.sh
sh rays/verify.sh
(cd selector
 python3 -B check.py >"$w/s";cmp check.log "$w/s";cat "$w/s"
 python3 -B audit.py
 lean -j1 Trace.lean >"$w/t";cmp lean.log "$w/t")
(cd sharp
 cp pencil.csv "$w/pencil"
 python3 -B read.py >"$w/sharp";cmp read.log "$w/sharp";cat "$w/sharp"
 cmp pencil.csv "$w/pencil";lean -j1 Angle.lean >"$w/a";cmp lean.log "$w/a")
(cd atlas
 cp Frontier.html "$w/page";python3 -B build.py;cmp Frontier.html "$w/page"
 sha256sum -c images.sha256)
if test -f data.sha256; then sha256sum --quiet -c data.sha256; fi
echo '164 to 173 replay passed'
