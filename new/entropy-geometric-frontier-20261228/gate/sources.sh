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
cat ../experience/pins.txt native/pins.txt price/pins.txt
pin 7f329118 "$study"/experience/{README,Participation,Threshold,Geometry}.md "$study"/marked/packet.csv "$study"/triangle/template.html 5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip
pin 8dfdc649 "$joint"/NINE-ROLE-JOINT-GATE-20270101.md
pin 40fa2e77 "$joint"/{NINE-ROLE-HISTORY-FIBRE-20270101.md,PARTICIPATION-PRICE-20270101.md,history-fibre-replay-20270101.js}
pin 57e822f0 "$joint"/{JOINT-CAUSAL-READ-PRICE-20270101.md,JOINT-RESTORE-PARETO-20270101.md,joint-restore-pareto-20270101.js}
pin 118f4ffb new/blueprint-gate/audit/{README.md,gate.rs}
pin 10712fc7 new/relational-origin/REPORT-67.md
pin d49caaaf "$joint"/{NINE-ROLE-JOINT-GATE-20270101.md,EIGHT-TO-GATE-20270101.md,eight-to-gate-replay-20270101.js}
pin c81cebcb new/correspondences/12/{README,Gate,Sign}.md
pin e0c7d275 new/relational-origin/REPORT-70.md
pin aa2bd2e0 new/blueprint-gate/delivery/README.md
pin 683cf018 framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md
} |LC_ALL=C sort -u
