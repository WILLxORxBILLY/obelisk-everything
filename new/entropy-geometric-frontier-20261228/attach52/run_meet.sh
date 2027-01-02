#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pin=bc00ef2adb48d228e5a8ef9c153ffd9eeef6ac7d
tmp=$(mktemp -d "$WORKDIR/meet52.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
if [[ $# -gt 0 ]]; then
    cp "$1/Obl.lean" "$1/me.py" "$tmp/"
else
    git show "$pin:obl-20261223/checks/Obl.lean" >"$tmp/Obl.lean"
    git show "$pin:obl-20261223/running/sessions/me.py" >"$tmp/me.py"
fi
cp Meet.lean "$tmp/"
(
    cd "$tmp"
    echo '83bd7b9f3df08cb479b63b4461accd763b284663871377ae4fc34f97d12b8bb5  Obl.lean'|sha256sum --check
    echo '47bd21248d6d2e140f38f0952582ed0a125af015168bbc1086be1b5bae72c8db  me.py'|sha256sum --check
    export LEAN_PATH="$tmp"
    lean -j1 -o Obl.olean Obl.lean > Obl.log
    lean -j1 -DwarningAsError=true Meet.lean
)
python3 -I replay_once.py "$WORKDIR/verified/target/debug/obelisk-lang" "$tmp/me.py"
