#!/bin/bash
# the draws of run 90, four at a time: bash counts.sh OUTFOLDER
D="$(cd "$(dirname "$0")" && pwd)"; O="$1"
r() { node "$D/mix.mjs" "$1" "$2" "$3" > "$O/m$1-$2"; }
(r 4 0 12; r 3 0 10) &
(r 4 1000 12; r 3 1000 10) &
(r 4 100 12; r 5 0 10; r 5 1000 10) &
(r 4 10 12; r 5 100 10) &
wait
cat "$O/m3-0" "$O/m3-1000" "$O/m4-0" "$O/m4-1000" "$O/m4-100" "$O/m4-10" "$O/m5-0" "$O/m5-1000" "$O/m5-100" > "$O/mix.log"
