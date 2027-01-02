#!/bin/sh
set -eu
cd "$(dirname "$0")"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
mkdir "$out/Obelisk"
export LEAN_PATH="$out"
lean --version
for mod in Obelisk/Recovery Otherness Trials; do
    lean -j1 -DwarningAsError=true -o "$out/$mod.olean" "$mod.lean" >"$out/report" || { cat "$out/report"; exit 1; }
    cat "$out/report"
    if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat' "$out/report"; then exit 1; fi
done
echo "Checked Obelisk recovery, the finite verifier and the 44 support tables."
