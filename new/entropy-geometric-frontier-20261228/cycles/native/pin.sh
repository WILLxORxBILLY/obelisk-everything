#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pin(){
    local ref path
    ref=$(git rev-parse "$1^{commit}")
    shift
    for path;do printf '%s:%s ' "$ref" "$path";git show "$ref:$path"|sha256sum|cut -d' ' -f1;done
}
pin 032fcf1f new/entropy-geometric-frontier-20261228/{service/native/service.py,fibres/native/Subset5.obl,fibres/native/tests.json}
pin 5916a44c algorithm-20261223/{checks/obl_eval2.py,ALGORITHM.md,joint-closure/LEDGER.md}
pin b0b2b623 new/joint-acquisition-frontier/GUARDED-WORD-TIGHT-BOUND-20270101.md
