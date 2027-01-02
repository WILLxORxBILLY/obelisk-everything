#!/bin/sh
set -eu
cd "$(dirname "$0")"
test -x "$B"
export OPENBLAS_NUM_THREADS=1
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
if test -f data.sha256;then sha256sum --quiet -c data.sha256;fi
(cd ../frontier24/beal;python3 -B native.py)
(cd ../resolve26/charged;cp readers.csv "$w/readers";python3 -B bank.py >"$w/bank";cmp bank.log "$w/bank";cmp readers.csv "$w/readers";cat "$w/bank")
sh fisher/verify.sh
for f in balanced sectors ports lifts;do
 sh "$f/verify.sh" >"$w/$f"
 cmp "$f/verification.log" "$w/$f"
 cat "$w/$f"
done
(cd redraw
 cp minor.csv trajectory.csv "$w"
 for f in trajectory verify control;do
   python3 -B "$f.py" >"$w/$f"
   cmp "$f.log" "$w/$f"
   cat "$w/$f"
 done
 for f in minor trajectory;do cmp "$f.csv" "$w/$f.csv";done)
(cd atlas
 cp Frontier.html "$w/page";python3 -B build.py;cmp Frontier.html "$w/page"
 sha256sum -c images.sha256)
if test -f data.sha256;then sha256sum --quiet -c data.sha256;fi
echo '174 through 182 matched'
