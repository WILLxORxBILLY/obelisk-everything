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
cat ../contact51/pins.txt
pin b7049174 "$study"/contact51/{README.md,Monitor.md,Progress.md,Schedule.md,Return.md,Geometry.md,monitor.json,wires.json,return.json,family.json,schedule.py,Orbit.obl,phase.py}
pin bc00ef2a obl-20261223/{checks/Obl.lean,running/sessions/me.py,OBL.md,DERIVATION.md,running/README.md,running/runner.py,drive/EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md}
pin d5d8ba30 algorithm-20261223/{ALGORITHM.md,checks/obl_eval2.py,joint-closure/LEDGER.md}
pin 9a86bd89 framework-20261223/{CHAIN.md,closure/PRIMITIVE-CLOSURE-AUDIT.md}
pin b7049174 1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/{D1,D6,D7,F3,F8,F11,F12,F13,F14,F18,F19,F20,F21,F22}/text.md
pin b7049174 1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/{engine,checker,lib,ast}.rs
pin b28cc1fd new/observer-composition/encounter/blind/README.md
pin 1fc2e491 new/integration/report-32/README.md
pin 4527af47 new/blueprint-obligation36/cover/COVER.md
pin 4527af47 new/blueprint-contact35/delivery/README.md
pin dc788b23 new/joint-acquisition-frontier/core-concordance-v1/CoreXXIII-RECEIPT.md
pin 59042c64 new/observer-composition/REPORT-51.md
pin 06d57efa new/integration/report-33/04-suffix.md
pin 4e61232f new/observable-act/regeneration/CLOCK.md
pin 59f2bd8c new/full-reuse/README.md
pin d105b0a0 framework-20261223/CHAIN.md
} |LC_ALL=C sort -u
