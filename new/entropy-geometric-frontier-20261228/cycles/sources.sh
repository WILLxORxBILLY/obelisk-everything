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
cat ../fibres/pins.txt native/pins.txt
pin 032fcf1f "$study"/fibres/{README.md,Theorem.md,Loops.md,Packet.md,packet.json,native/tests.json,native/Subset5.obl} "$study"/{gate/centre.json,marked/packet.csv,marked/data.json,service/native/service.py,gate/Geometry.md,centre/Pulse.md}
pin 098ecbef algorithm-20261223/{ALGORITHM.md,joint-closure/LEDGER.md,checks/obl_eval2.py}
pin d92abba4 2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Primitives.lean 1-obl-language/20261222-repo-obelisk-obl-foundations/{fundamental-9d56c052/{DICTIONARY.md,lean/UnifiedDots.lean},sources/obelisk-v7/CANON.md}
pin 91503c85 "$joint"/FIRST-PRINCIPLES-AUDIT-20270101.md
pin 4e55549d algorithm-20261223/{ALGORITHM.md,joint-closure/LEDGER.md}
pin 50740f89 "$joint"/{SAME-CASE-PARITY-PROBES-20270101.md,same-case-parity-probes.cjs,same-case-parity-probes-replay.json}
} |LC_ALL=C sort -u
