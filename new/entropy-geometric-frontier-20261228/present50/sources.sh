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
cat ../signal49/pins.txt
pin b2ce4e5c "$study"/signal49/{Minimum.md,Antipode.md,Acquisition.md,Spread.md,Fusion.md,Blind.md,Exposure.md,hidden.json,panels.json,Spread.obl} "$study"/marked/{Bridge.md,Arc.md,Geometry.md,packet.csv} "$study"/cycle/winner.txt "$study"/gate/native/Nine.obl "$study"/floor48/{rail.py,charge.py,Floor.md}
pin e5cac119 algorithm-20261223/{ALGORITHM.md,checks/obl_eval2.py,joint-closure/LEDGER.md}
pin bf14a519 "$joint"/delayed-production/{EXCLUSIVE-COMPILER.md,COHERENT-HEXAGON.md}
pin 98bd9bd4 "$joint"/{WHOLE-PROGRAM-ASSESSMENT-20270102-0256.md,PRIMITIVE-TO-SUBSTRATE-COMPOSITION-20270102.md,RELATIVE-FRAME-AND-HIDDEN-SECTION-20270102.md,ACTUAL-EIGHT-COVARIANCE-20270102.md,core-concordance-v1/PortConcordance.obl}
pin 8847a908 new/paid-return/{Service.md,Transfer.md}
pin 146864d6 new/correspondences/20/Theorem.md
pin 5c6077d2 new/observer-composition/REPORT-49.md
pin eca20e7e framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md
pin 7d75c6f6 new/blueprint-demand33/REUSE.md
pin 48219c6e new/relational-origin/HANDOFF-88.md
pin e37c8804 new/integration/report-30/04-calibration.md
pin ce0c486f framework-20261223/closure/weight/WEIGHT.md
pin e0c4ac4a new/integration/report-31/01-source.md
pin 1f868094 "$joint"/core-concordance-v1/CORE-CONCORDANCE-CONTINUATION-20270102.md
pin 8a519207 new/observer-composition/REPORT-50.md
pin f57116d3 new/blueprint-feedback34/PLATEAU.md
pin 3d46c572 new/compact-return/HANDOFF.md
pin 1f868094 "$joint"/core-concordance-v1/{STATE-GEOMETRY-THEOREM.md,QUATERNIONIC-CONTINUUM.md,PROOF.md,MOVING-ATLAS-THEOREM.md}
} |LC_ALL=C sort -u
