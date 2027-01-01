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
cat ../process/pins.txt fixtures/pins.txt
pin 501948c398fe "$study"/process/{README,Contraction,Locus,Height,Reuse}.md "$study"/process/{body.html,atlas.js,audit.json,rounds.json,visits.json,stationary.json} "$study"/{marked/packet.csv,marked/Arc.md,marked/Geometry.md,Geometry.md,build_report.py,triangle/template.html}
pin 20f037ea12ac "$joint"/{NEXT-JOINT-PRIMITIVE-CLOSURE,FOUNDATIONAL-SYNTHESIS,UNPUBLISHED-THEOREM-REGISTER}-20261231.md
pin 32e210f90bcc "$joint"/{COHERENT-CONTACT-COVER,MIXED-CONTACT-CONCURRENCY}-20261231.md "$joint"/{coherent-contact-cover,mixed-contact-concurrency}-replay.{js,json}
pin 43a6d8337fc0 "$joint"/{FALSE-GEOMETRIC-BRIDGE-20270101.md,seed-enlistment-replay.js,seed-enlistment-replay.json,SELECTED-SQUARE-DUALITY-20270101.md}
pin ff000d232efd framework-20261223/{related/ELLIS-measure.md,SHARED.md,checks/EllisMeasure.lean}
pin a64bce18d2c9 framework-20261223/checks/{Evenly,OneEnd}.lean
pin a0887be1d95d algorithm-20261223/{ALGORITHM.md,checks/fork_checks.log,checks/fork_checks.py}
pin bedf8ac9baff new/report-parity/operation/UNIFORM.md
pin e4e5eb7b8aae deep-pass-20261222/{BACKFILL-20261231.md,tools/ratio_potential_check.py,tools/ratio_potential_check.log,tools/basin_check.py}
pin 2bc9407634d3 new/relational-origin/REPORT-{62,63}.md
pin a110dfc4c5d1 new/correspondences/10/{README,Loop,Contacts,Readout}.md
pin fa16408896f2 new/blueprint-closure/README.md
pin 072acc818198 new/hidden-return/20/bridge.py
pin 6727a1458da2 new/open-exploration-20261228/finster/closure20/coherent/README.md
pin 468dae888d29 new/paper-frontier/13/{README,Ledger,Square}.md
pin 82db92d2c02d new/relational-origin/REPORT-64.md
pin faa8ce1c1735 new/integration/report-21/01-price.md
pin 83ac3960cf2f framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md
pin 9f4fcd880d0d new/open-exploration-20261228/finster/closure20/complement/README.md
} |LC_ALL=C sort -u
