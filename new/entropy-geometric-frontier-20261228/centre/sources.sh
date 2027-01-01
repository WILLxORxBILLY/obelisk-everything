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
cat ../rollback/pins.txt e6/pins.txt hinge/pins.txt
pin bc825ccf "$study"/rollback/{README.md,Charge.md,ledger.py,ledger.json,lean/Geometry.lean} "$study"/{marked/data.json,marked/Arc.md,Geometry.md,service/Phase.md}
pin 0915b425 algorithm-20261223/checks/{fork_checks.py,transcript_obl.py,transcript_obl.log}
} |LC_ALL=C sort -u
