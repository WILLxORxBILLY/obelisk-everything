#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pin(){
    local ref path
    ref=$(git rev-parse "$1^{commit}")
    shift
    for path;do printf '%s:%s ' "$ref" "$path";git show "$ref:$path"|sha256sum|cut -d' ' -f1;done
}
pin f8081d42 new/entropy-geometric-frontier-20261228/{service/native/service.py,cycles/data.json,rollback/ledger.json}
pin 4e55549d algorithm-20261223/{ALGORITHM.md,joint-closure/LEDGER.md,checks/obl_eval2.py}
