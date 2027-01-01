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
cat ../service/pins.txt native/pins.txt growth/pins.txt
pin 86fd730e "$study"/service/{README.md,monitor/peer.js,monitor/Cut.md,Orbit.md,Phase.md,orbit.json,receipt.py} "$study"/gate/centre.json
pin 81b50c1b "$joint"/UNLABELLED-ROLLBACK-20270101.md
pin dae901c9 "$joint"/NEXT-COMPOSABLE-EXECUTION-20270101.md
pin 32c90291 framework-20261223/terminal-witness/{README.md,Fork.lean}
pin e5cc3399 framework-20261223/closure/{fcfs_check.py,PRIMITIVE-CLOSURE-AUDIT.md} framework-20261223/checks/EvenOnTheWay.lean
pin 69b4a440 new/blueprint-transfer/{controller.tsv,runtime/README.md}
pin d633ebf5 new/relational-origin/REPORT-{74,75}.md
pin dd0e991a new/joint-acquisition-frontier/PROTECTED-CARRIER-EXTENSION-20270101.md
pin 71685c98 new/integration/report-24/{README,01-law,03-frontier}.md
} |LC_ALL=C sort -u
