#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8
: "${OBELISK:?Set OBELISK to obelisk-lang or use replay-engine.sh}"
python3 --version
lean --version
node --version
sha256sum -c inputs/sha256
(
cd inputs
node nine-role-gate-replay-20270101.js | cmp - nine-role-gate-results-20270101.json
node history-fibre-replay-20270101.js | sha256sum | grep '^c2813b3a553f2421f90f62dbb15a859aae89b92a104b0f6c4d685d8825d42d00 '
node joint-restore-pareto-20270101.js | sha256sum | grep '^bf21c894fe63ed6b97343f83839a05ab6d493b2ccb74c7d190e9b9eb4afdfa78 '
)
echo 'peer replays matched'
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Receipt.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Receipt.lean
for f in gate carrier geodesic search tail effect joint native build;do python3 -B "$f.py";done
if [[ "${1:-}" == --render ]];then python3 -B render.py;fi
echo 'PASS · Integration 22'
