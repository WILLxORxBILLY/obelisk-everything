#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8
test -x "$OBELISK"
python3 --version
lean --version
node --version
sha256sum -c inputs/sha256
(cd inputs
node eight-to-gate-replay-20270101.js | cmp - eight-to-gate-results-20270101.json
node original-eight-terminal-witness-replay-20270101.js | cmp - witness-result.json)
echo 'peer replays matched'
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Junction.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Junction.lean
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export PANEL="$work/panel" CLOSURE="$work/close"
g++ -std=c++17 -O3 -mpopcnt panels.cpp -o "$PANEL"
g++ -std=c++17 -O3 closure.cpp -o "$CLOSURE"
for f in service clock trees late adaptive fixed double price bill audit native build;do python3 -B "$f.py";done
if [[ "$*" == --render ]];then python3 -B render.py;fi
echo 'PASS · Integration 23'
