#!/bin/sh
# From the folder containing this file. Leave results and source unchanged.
set -eu
here=$PWD
if [ -d "$here/archive" ]; then ROOT="$here/archive"; else ROOT=$(cd ../.. && pwd); fi
export ROOT PYTHONDONTWRITEBYTECODE=1
dest=$(mktemp -d "${TMPDIR:-/tmp}/field-run.XXXXXXXX")
echo "Fresh replay directory $dest"
if [ -z "${B:-}" ]; then
    W=$dest/build; export W
    sh build.sh
    B=$W/target/release/obelisk-lang; export B
fi
cp ./*.py ./*.json ./*.bin ./*.lean ./explorer.in "$dest/"
cd "$dest"
python3 bridge.py > results.json
cmp results.json "$here/results.json"
python3 replay.py
python3 consumer.py
diff -qr native "$here/native"
cmp live.json "$here/live.json"
python3 uniform.py example.json Example.obl > example-meta.json
python3 verify.py
python3 verify_live.py
python3 circuit_check.py > circuit.json
cmp circuit.json "$here/circuit.json"
lean Components.lean > lean.txt
cmp lean.txt "$here/lean.txt"
if [ "${VISUALS:-0}" = 1 ]; then
    python3 visuals.py
    cmp explorer.html "$here/explorer.html"
    python3 ui_test.py
fi
echo PASS
