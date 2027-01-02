#!/bin/bash
# all counts of run 89, four at a time: bash counts.sh OUTFOLDER   (about 50 seconds)
D="$(cd "$(dirname "$0")" && pwd)"; O="$1"
r() { node "$D/meet.mjs" "$1" "$2" "$3" > "$O/$1$2"; }
(r ways 3 12; r ways 1 8; r sets 2 10) &
(r ways 4 12; r ways 2 10; r sets 3 10) &
(r ways 5 12; r sets 5 10) &
(r sets 4 12; r ways 6 10; r sets 6 10) &
wait
for k in ways sets; do for d in 1 2 3 4 5 6; do if [ -f "$O/$k$d" ]; then cat "$O/$k$d"; fi; done > "$O/$k.log"; done
