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
cp *.py route.cpp Coils.lean matrices.json atlas.in board.png "$work/"
cd "$work"
cargo --version
rustc --version
lean --version
python --version
python -c 'import scipy,numpy,matplotlib,flint; print(flint.__version__,scipy.__version__,numpy.__version__,matplotlib.__version__)'
if [ -d "$src/support/vendor" ]; then
  mkdir -p .cargo
  printf '[source.crates-io]\nreplace-with = "local"\n[source.local]\ndirectory = "%s"\n' "$src/support/vendor" > .cargo/config.toml
  export CARGO_NET_OFFLINE=true
fi
cargo build --locked --manifest-path a/b/rust/Cargo.toml
export PATH="$work/a/b/rust/target/debug:$PATH"
obelisk-lang dict > dictionary.json
python -c 'import json; d=json.load(open("dictionary.json"))["payload"]["result"]; assert len(d["entries"])==d["word_count"]==32'
lean Coils.lean > lean.log
cmp lean.log "$src/lean.log"
python native.py > native.json
cmp Lift.obl "$src/Lift.obl"
cmp native.json "$src/native.json"
python barrier.py
python qualify.py blank
python qualify.py test > qualify.json
python trace.py test
for file in logic.csv parts.csv qualify.json; do cmp "$file" "$src/$file"; done
ngspice -v
python pulse.py > pulse.json
cmp Pulse.cir "$src/Pulse.cir"
python - "$src" <<'PY'
import sys,json,math
a,b=[json.load(open(n+'/pulse.json')) for n in ['.',sys.argv[1]]]
for x,y in zip(a,b,strict=True):
    assert x.keys()==y.keys()
    for k,v in x.items():assert math.isclose(v,y[k],abs_tol=.0001,rel_tol=.0001),k
PY
cp -R "$src/fab" "$src/VI-fab.zip" "$src/net.xml" "$src/pins.csv" .
python audit.py > audit.json
cmp audit.json "$src/audit.json"
if [ "${CHECK_CAD:-1}" = 1 ]; then
  kicad-cli version
  g++ --version
  sh "$src/fab.sh" > fabrication.log
  for file in pins.csv VI.kicad_pcb VI.kicad_sch VI.kicad_pro Obelisk.kicad_sym tracks.txt grid.txt; do cmp "$file" "$src/$file"; done
  diff -r Obelisk.pretty "$src/Obelisk.pretty"
  python audit.py > regenerated.json
  cmp audit.json regenerated.json
fi
cp "$src/board.png" .
python plate.py
cmp atlas.html "$src/atlas.html"
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS native, Lean, archived v3 barrier, pulse sensitivity, acceptance tooling, copper verification and atlas'
