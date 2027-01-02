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
cat ../floor48/pins.txt
pin 50eaba19 new/joint-acquisition-frontier/OLDER-FOUNDATIONS-RECOVERY-20270102.md
pin 01044084 new/joint-acquisition-frontier/FORGOTTEN-FRONTIERS-20270102.md
pin 698b9e12 new/joint-acquisition-frontier/MASTER-HISTORICAL-COMPOSITION-20270101.md
pin ec844222 algorithm-20261223/ALGORITHM.md
pin ec844222 algorithm-20261223/joint-closure/LEDGER.md
pin aa469556 new/observable-loop/SIGNAL.md
pin aa469556 new/observable-loop/WINDOWS.md
pin aa469556 new/observable-loop/GATE.md
pin aa469556 new/observable-loop/CONTRAST.md
pin aa469556 new/observable-loop/METER.md
pin 00ca83bf new/integration/report-29/01-panel.md
pin 00ca83bf new/integration/report-29/01b-calibration.md
pin 00ca83bf new/integration/report-29/02-prices.md
pin 00ca83bf new/integration/report-29/03-writer.md
pin 00ca83bf new/integration/report-29/06-ledger.md
pin b84c0179 new/open-exploration-20261228/finster/resolve26/round/README.md
pin b84c0179 new/open-exploration-20261228/finster/resolve26/Handoff.md
pin 1aa2273b new/joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md
pin 1aa2273b new/joint-acquisition-frontier/CHARGED-REDRAW-DYNAMICS-20270102.md
pin 1aa2273b new/joint-acquisition-frontier/OPERATIONAL-HIDDEN-CONTEXT-GAME-20270102.md
pin 1aa2273b "$joint"/{FULL-RESEARCH-ROUTING-20270102-0204.md,charged-redraw-check.js}
pin ec844222 algorithm-20261223/checks/obl_eval2.py
pin c1d72734 "$study"/floor48/{rail.py,charge.py,panel.json,tour8.json,Tour.obl,Floor.md,Faults.md,Charge.md,Response.md} "$study"/marked/packet.csv
pin 797c8899 new/paid-return/{Service,Selector}.md
pin 5d036dad new/integration/report-30/{01-hidden,04-calibration}.md
pin 93fe36cb new/quaternionic-descent/SIGNED-DESCENT.md
pin e61867c1 new/open-exploration-20261228/finster/coherence27/redraw/README.md
pin 42b948df "$joint"/CHARGED-REDRAW-DYNAMICS-20270102.md
} |LC_ALL=C sort -u
