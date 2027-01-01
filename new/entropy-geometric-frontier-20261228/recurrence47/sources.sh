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
cat ../complement/pins.txt
pin e50a437c "$study"/complement/{Source.md,Depth.md,Return.md,Geometry.md,Replay.md,Alignment.md,Population.md,contacts.json,lean/Cross.lean,lean/Dyadic.lean} "$study"/native/{Reentry.obl,controls.py} "$study"/marked/packet.csv
pin f861e6be "$joint"/delayed-production/{ADAPTIVE.md,adaptive-verify.js}
pin bf14a519 "$joint"/delayed-production/{COHERENT-HEXAGON.md,hexagon-verify.js,GEOMETRIC-LOGIC.md,EXCLUSIVE-COMPILER.md,CLOCK-EXECUTOR.md}
} |LC_ALL=C sort -u
