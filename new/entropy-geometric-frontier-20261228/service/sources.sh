#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
study=new/entropy-geometric-frontier-20261228
joint=new/joint-acquisition-frontier
pin(){
    local ref path
    ref=$(git rev-parse "$1^{commit}")
    shift
    for path; do
        printf '%s:%s ' "$ref" "$path"
        git show "$ref:$path" |sha256sum|cut -d' ' -f1
    done
}
{
cat ../gate/pins.txt native/pins.txt clock/pins.txt
pin 0d69b63d "$study"/gate/{README.md,Histories.md,Geometry.md,centre.json,lean/Gate.lean} "$study"/marked/{packet.csv,Arc.md}
pin 236709c2 "$joint"/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md
pin 2f2a5a5c "$joint"/original-eight-terminal-witness-replay-20270101.js
pin 63d61ad0 "$joint"/REFERENCE-FAULT-PRICE-20270101.md
pin b5563ecb new/relational-origin/REPORT-71.md
pin c70115bf new/own-past/README.md
pin d1683268 new/integration/report-22/{01-game,05-clock}.md
pin 9a652b98 "$joint"/{FORCED-CONTINUATION-MONITOR-20270101.md,forced-continuation-monitor-20270101.js}
pin 903b2aaf new/relational-origin/REPORT-{72,73}.md
pin 04bfd887 new/correspondences/13/{README,Recovery}.md
pin 8683c63e new/blueprint-eight/README.md
} |LC_ALL=C sort -u
