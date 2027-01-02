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
export PYTHONPATH=$repo/6-older/20261222-repo-obelisk-v3${EXTRA_PYTHONPATH:+:$EXTRA_PYTHONPATH}
mkdir -p "$work/a/b" "$work/obelisk-v8/rust/crates"
cp -R "$repo/$lang/fundamental-9d56c052/rust" "$work/a/b/"
cp -R "$repo/obl-20261223/obl/obelisk-core-stand-in" "$work/obelisk-v8/rust/crates/obelisk-core"
cp *.py route.cpp Seven.lean *.sh atlas.in "$work/"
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
python closure.py >closure.json
cmp Stars.obl "$src/Stars.obl"
cmp closure.json "$src/closure.json"
python logic.py
cmp gates.json "$src/gates.json"
cp -R "$src/Cell" "$src/Mesh" .
python audit.py >audit.json
cmp audit.json "$src/audit.json"
if [ "${CHECK_CAD:-1}" = 1 ]; then
  kicad-cli version
  g++ --version
  mv Mesh oldMesh
  mv Cell oldCell
  sh fab.sh > fabrication.log 2>&1
  for u in Cell Mesh; do
    for file in pins.csv VIII.kicad_pcb VIII.kicad_sch VIII.kicad_pro Obelisk.kicad_sym tracks.txt grid.txt; do cmp "$u/$file" "$src/$u/$file"; done
    diff -r "$u/Obelisk.pretty" "$src/$u/Obelisk.pretty"
    cp "$src/$u/board.png" "$u/"
  done
  python audit.py > regenerated.json
  cmp audit.json regenerated.json
fi
python parts.py
cmp BOM.csv "$src/BOM.csv"
python circuit.py >circuit.json
cmp circuit.json "$src/circuit.json"
python diagnose.py >diagnose.json
cmp diagnose.json "$src/diagnose.json"
python scope.py --test
python load.py >load.json
cmp Load.cir "$src/Load.cir"
python - "$src" <<'PY'
import sys,json,math
a,b=[json.load(open(n+'/load.json')) for n in ['.',sys.argv[1]]]
for k in ['trip_volts','same_current_V']:assert a[k]==b[k]
for x,y in zip(a['runs'],b['runs'],strict=True):
    assert x.keys()==y.keys()
    for k,v in x.items():assert math.isclose(v,y[k],abs_tol=.0001,rel_tol=.0001),k
PY
python plate.py
cmp atlas.html "$src/atlas.html"
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS native, Lean, winding identity, gate simulation, load models, copper verification and atlas'
