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
cat ../cycles/pins.txt native/pins.txt
pin f8081d42 "$study"/cycles/{README.md,Potential.md,Flow.md,Packet.md,tape.py,data.json,lean/Turns.lean} "$study"/cycle/{winner.txt,native/words.json,Orders.md} "$study"/{prepare/support/upper.json,marked/packet.csv,gate/Geometry.md}
pin 66d2a587 "$joint"/{MATROID-HISTORY-PRICE-20270101.md,STANDARD-COMPLEXITY-RESTORATION-20270101.md,FIRST-PRINCIPLES-AUDIT-20270101.md}
pin 08106705 "$joint"/{NATIVE-QUOTA-SPAN-20270101.md,native-quota-span.cjs,native-quota-span-replay.json,WHOLE-BOARD-RECONCILIATION-20270101.md,CONTINUATION-MATROID-PRICE-20270101.md}
pin f7c6fc19 new/fork-beal/after/controller22/rows.json
} |LC_ALL=C sort -u
