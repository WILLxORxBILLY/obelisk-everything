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
cp *.py IX.png Seven.lean *.sh atlas.in "$work/"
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
lean Seven.lean > lean.log
cmp lean.log "$src/lean.log"
python native.py > native.json
cmp Lift.obl "$src/Lift.obl"
cmp native.json "$src/native.json"
for test in geometry factor invariant; do
  python "$test.py" > "$test.json"
  cmp "$test.json" "$src/$test.json"
done
cmp Edges.obl "$src/Edges.obl"
python plan.py >profiles.json
cmp profiles.json "$src/profiles.json"
cp -R "$src/mechanism" .
verify_geometry() {
  python assembly.py >assembly.json
  python motion.py >motion.json
  for n in assembly motion travel reuse; do cmp "$n.json" "$src/$n.json"; done
}
verify_geometry
if [ "${CHECK_CAD:-1}" = 1 ]; then
  mv mechanism archived
  python cad.py
  cmp mechanism/installation.csv archived/installation.csv
  verify_geometry
fi
python receipt.py --test
python marks.py
python plate.py
cmp atlas.html "$src/atlas.html"
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS native, Lean, comparison budget, factor recovery, STEP, DXF, retention and atlas'
