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
cat ../attach52/pins.txt
pin a14ff3aa "$study"/attach52/{README.md,Map.md,Meeting.md,Flux.md,Twins.md,Geometry.md,Repair.md,seal.json,twins.json,repair.json,lags.json,lean/Scope.md}
pin a14ff3aa "$study"/contact51/{family.py,Schedule.md,Contact.md,Return.md,Monitor.md,Progress.md,wires.json}
pin 1475e4a1 algorithm-20261223/ALGORITHM.md
pin 1475e4a1 algorithm-20261223/joint-closure/LEDGER.md
pin 9aeabd2d obl-20261223/HANDOFF.md
pin 9aeabd2d obl-20261223/checks/Obl.lean
pin e3838377 framework-20261223/CHAIN.md
pin 2f0348b5 new/observer-composition/REPORT-54.md
pin 2f0348b5 new/observer-composition/REPORT-53.md
pin 2f0348b5 new/observer-composition/REPORT-52.md
pin f9da55ef new/relational-origin/HANDOFF-97.md
pin 48be152b new/site-binding/README.md
pin 48be152b new/source-continuity/README.md
pin 48be152b new/whole-change/README.md
pin 393bf81e new/physical-bridge/README.md
pin 393bf81e new/self-enactment/README.md
pin 364ce0d4 new/joint-acquisition-frontier/delayed-production/SAME-SLOT-EXECUTOR.md
pin 364ce0d4 new/joint-acquisition-frontier/SOURCE-AUTHENTICATION-20270101.md
pin 364ce0d4 new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVII-NATIVE-CUT-CONCORDANCE.md
pin 172b1aacdf new/internal-law/README.md
pin b6ecc38c33 new/unpointed-history/README.md
pin cf8b942779 new/discovery-seven/THEOREM.md
} |LC_ALL=C sort -u
