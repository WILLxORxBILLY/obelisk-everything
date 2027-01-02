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
cp *.py XI.png Contact.lean *.cpp *.sh atlas.in "$work/"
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
lean -s 60000 Contact.lean >lean.log
cmp lean.log "$src/lean.log"
test_record(){
  python "$1.py" >"$2.json"
  cmp "$2.json" "$src/$2.json"
}
test_record native native
test_record machine machine
cmp pins.csv "$src/pins.csv"
test_record pivot pivot
cmp pivot.csv "$src/pivot.csv"
test_record replay_native replay_native &
native_job=$!
test_record audit audit
g++ -std=c++17 -O3 sweep.cpp -o sweep
./sweep >sweep.json
cmp sweep.json "$src/sweep.json"
cp -R "$src/mechanism" .
verify_geometry() {
  test_record assembly assembly
  cmp recovered.csv "$src/recovered.csv"
  test_record motion motion
  cmp curves.json "$src/curves.json"
  test_record limits limits
  cmp pivot.csv pair-readback.csv
  test_record pair_limits pair_limits
}
verify_geometry
if [ "${CHECK_CAD:-1}" = 1 ]; then
  mv mechanism archived
  python cad.py
  for f in Wheel Matrix DualRead Pair; do cmp mechanism/$f.csv archived/$f.csv; done
  verify_geometry
fi
./sweep recovered.csv >sweep2.json
cmp sweep2.json sweep.json
g++ -std=c++17 -O3 local.cpp -o local
./local >local.json
cmp local.json "$src/local.json"
wait "$native_job"
for f in Lift Contacts Local; do cmp "$f.obl" "$src/$f.obl"; done
python receipt.py --test
python pair_receipt.py --test
python plate.py
cmp atlas.html "$src/atlas.html"
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS native, Lean, all triples on both designs, STEP, contact profile, stroke limits, faults and atlas'
