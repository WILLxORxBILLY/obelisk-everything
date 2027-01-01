#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
before=$(sha256sum front.json inputs.json Five.obl Orbit.obl receipt.json)
python3 -I front.py |diff -u front.log -
python3 -I build.py |diff -u build.log -
if [[ "${1:-}" == --full ]];then
    while read -r ref hash;do git show "$ref" |sha256sum |grep -q "^$hash ";done <pins.txt
    git show 4c81047f170bcc0ee74dfa3381156a393cdfd3c2:new/fork-beal/after/joint/common/inputs.json |cmp - inputs.json
    python3 -I run.py |diff -u run.log -
fi
echo "$before"|sha256sum -c -
