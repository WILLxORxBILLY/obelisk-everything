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
cat ../centre/pins.txt append/pins.txt native/pins.txt
pin 986a078b "$joint"/{GUARDED-SUBSET-KERNEL-20270101.md,guarded-subset-kernel.cjs,guarded-subset-kernel-replay.json,FORWARD-BACKWARD-RANK-DEFECT-20270101.md}
pin b0b2b623 "$joint"/{GUARDED-WORD-TIGHT-BOUND-20270101.md,guarded-word-tight-bound.cjs,guarded-word-tight-bound-replay.json}
pin e0bec729 "$joint"/{GUARDED-WORD-NORMAL-FORM-20270101.md,NEXT-STRUCTURAL-REDUCTIONS-20270101.md}
pin 347f9d2e "$study"/centre/{README.md,Law.md,law.json,lean/Readout.lean} "$study"/{service/Phase.md,triangle/template.html,marked/packet.csv}
pin 5916a44c algorithm-20261223/{ALGORITHM.md,joint-closure/LEDGER.md,checks/obl_eval2.py}
} |LC_ALL=C sort -u
