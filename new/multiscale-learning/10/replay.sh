#!/bin/sh
# Run from a checkout of this branch, or from the extracted distribution.
set -eu
cd "$(dirname "$0")"
src=$PWD
work=$(mktemp -d "${REPLAY_PARENT:-$PWD}/replay.XXXXXXXX")
echo "Outputs: $work"
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
if [ -d support ]; then
  repo=$src/support
else
  repo=$(git rev-parse --show-toplevel)
fi
lang=1-obl-language/20261222-repo-obelisk-obl-foundations
mkdir -p "$work/a/b" "$work/obelisk-v8/rust/crates"
cp -R "$repo/$lang/fundamental-9d56c052/rust" "$work/a/b/"
cp -R "$repo/obl-20261223/obl/obelisk-core-stand-in" "$work/obelisk-v8/rust/crates/obelisk-core"
cp *.py X.png Feedback.lean *.sh atlas.in "$work/"
cd "$work"
cargo --version
rustc --version
lean --version
python --version
python -c 'import numpy,matplotlib; print(numpy.__version__,matplotlib.__version__)'
if [ -d "$src/support/vendor" ]; then
  mkdir -p .cargo
  printf '[source.crates-io]\nreplace-with = "local"\n[source.local]\ndirectory = "%s"\n' "$src/support/vendor" > .cargo/config.toml
  export CARGO_NET_OFFLINE=true
fi
cargo build --locked --manifest-path a/b/rust/Cargo.toml
export PATH="$work/a/b/rust/target/debug:$PATH"
obelisk-lang dict > dictionary.json
python -c 'import json; d=json.load(open("dictionary.json"))["payload"]["result"]; assert len(d["entries"])==d["word_count"]==32'
ulimit -s 64000
lean -s 60000 Feedback.lean >lean.log
cmp lean.log "$src/lean.log"
test_record(){
  python "$1.py" >"$2.json"
  cmp "$2.json" "$src/$2.json"
}
test_record native native
test_record search words
test_record cycle cycle
test_record check checks
test_record ring ring
test_record verify verify
for f in Lift Ring Orbit; do cmp "$f.obl" "$src/$f.obl"; done
cp -R "$src/mechanism" .
verify_geometry() {
  test_record assembly assembly
  test_record motion motion
  cmp trace.json "$src/trace.json"
}
verify_geometry
if [ "${CHECK_CAD:-1}" = 1 ]; then
  mv mechanism archived
  python cad.py
  cmp mechanism/installation.csv archived/installation.csv
  verify_geometry
fi
python receipt.py --test
python plate.py
cmp atlas.html "$src/atlas.html"
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS native, Lean, ring closure, compiler, STEP, DXF, contacts and atlas'
