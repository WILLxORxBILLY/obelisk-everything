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
cat ../recurrence47/pins.txt
pin b672bc98 "$study"/recurrence47/{Hex.md,Receipt.md,Floor.md,Service.md,lean/Section.lean} "$study"/gate/native/Nine.obl "$study"/marked/Arc.md
pin 98474f95 "$joint"/{NEXT-IDLE-WAVE-20270102-0048.md,FEEDBACK-SUBSTRATE-SYNTHESIS-20270101.md,WHOLE-BOARD-SYNTHESIS-20270102-0018.md,CHARGE-ENTROPY-TIGHT-FRAME-20270102.md,CHARGED-PRODUCTION-MEASURE-20270102.md,CRITICAL-EXPONENTIAL-COMPOSITION-20270101.md,FAULT-TOLERANT-CURVATURE-COMPASS-20270102.md,GENERAL-CURVATURE-COMPASS-20270102.md,COUNTED-GEOMETRY-SATURATION-20270102.md,charged-production-verify.js} "$joint"/delayed-production/{SAME-SLOT-EXECUTOR.md,SIGNED-LOCAL-ROUTING.md,same-slot-verify.js}
pin 0aba421c algorithm-20261223/{ALGORITHM.md,checks/obl_eval2.py,joint-closure/LEDGER.md}
pin 2f54241c deep-pass-20261222/visual-atlas/RESULTS.md
pin ce21deac new/open-exploration-20261228/finster/advance25/{README.md,Reuse.md}
pin 3f714902 framework-20261223/closure/time/README.md
pin 243185ca 20261222-drive-obelisk/obelisk-v6-wt/{minimum-recovery/gravity/verify.py,gravity-recovery/check.py,minimum-recovery/critical-cover/README.md,minimum-recovery/entropy/Counting.md} 20261222-repo-obelisk-research-20261220/sources/worktree/gamma-growth-01a2913b/physics/Report.md
} |LC_ALL=C sort -u
