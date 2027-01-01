#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ "${1:-}" == --full ]];then
    git show 032fcf1f39290ef9947829dc6cbf2111706446dc:new/entropy-geometric-frontier-20261228/fibres/native/tests.json | cmp - ../../fibres/native/tests.json
fi
python3 -I macros.py | diff -u macros.log -
echo "Guarded words, menus, lifts and exact contact gaps verified"
