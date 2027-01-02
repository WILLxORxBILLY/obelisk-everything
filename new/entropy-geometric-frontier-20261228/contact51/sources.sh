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
cat ../present50/pins.txt
pin b399df8e "$study"/present50/{README.md,Logic.md,Carry.md,Walk.md,Null.md,Payload.md,Clock.md,Bridge.md,Filter.md,walk.py,walk.json,boot.json,bootstrap.py,boxes.json,Section.obl,filter.py,filter.json} "$study"/marked/{Arc.md,Bridge.md,Geometry.md,packet.csv}
pin 6bf8554b algorithm-20261223/{ALGORITHM.md,checks/obl_eval2.py,joint-closure/LEDGER.md}
pin b399df8e 1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/{D1,D6,D7,F3,F8,F11,F12,F13,F14,F18,F20,F21,F22}/text.md
pin 3cdf7c0b framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md
pin 3cdf7c0b framework-20261223/CHAIN.md
pin 1db9f9ef new/observer-composition/REPORT-50.md
pin 3f2d3447 new/relational-origin/HANDOFF-91.md
pin 3f2d3447 new/relational-origin/CAUSAL.md
pin 3f2d3447 new/relational-origin/ENABLE.md
pin 3f2d3447 new/relational-origin/CONTACT.md
pin f7b83638 new/empty-history/DETECTION.md
pin f7b83638 new/empty-history/README.md
pin f7b83638 new/empty-history/SELECTION.md
pin f7b83638 new/first-act/BOUNDARY.md
pin f7b83638 new/first-act/ZERO.md
pin 7624feb6 new/joint-acquisition-frontier/core-concordance-v1/L2-L3-STATE-LAW-AND-NATIVE-INTERFACE.md
pin 7624feb6 new/joint-acquisition-frontier/core-concordance-v1/LOCALITY-DYNAMISM-AND-MASK-PRESERVATION.md
pin 4a3689c4 new/open-exploration-20261228/finster/frontier28/Handoff.md
pin b399df8e "$study"/action/Dynamics.md
pin 47c0efcc framework-20261223/CHAIN.md
pin 438b852f new/no-origin/ONSET.md
pin d866c662 "$joint"/core-concordance-v1/NONINVERTIBLE-FUSION-INDIVISIBLE-STOCHASTIC-REPAIR.md
pin 2c6dd564 obl-20261223/DERIVATION.md
pin ec27630c new/blueprint-contact35/alias/AUDIT.md
pin 3a736877 new/master-unification/reference/DYNAMISM.md
} |LC_ALL=C sort -u
