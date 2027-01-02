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
cp *.py Closure.lean matrices.json atlas.in "$work/"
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
lean Closure.lean > lean.log
cmp lean.log "$src/lean.log"
python native.py > native.json
cmp Lift.obl "$src/Lift.obl"
cmp native.json "$src/native.json"
python closure.py > closure.json
cmp Fusion.obl "$src/Fusion.obl"
cmp closure.json "$src/closure.json"
python certify.py > certificate.json
python margins.py > margins.json
ngspice -v
python field.py > field.json
python net.py > net.json
python coast.py > coast.json
python balance.py > balance.json
python scale.py > scale.json
python compare.py
for file in Coast Return Wide Hub; do cmp "$file.cir" "$src/$file.cir"; done
python - "$src" <<'PY'
import sys,math,json
from pathlib import Path
def match(x,y):
    if isinstance(x,dict):
        assert x.keys()==y.keys()
        for k in x: match(x[k],y[k])
    elif isinstance(x,list):
        for a,b in zip(x,y,strict=True): match(a,b)
    elif isinstance(x,float): assert math.isclose(x,y,abs_tol=1e-7,rel_tol=1e-7),(x,y)
    else: assert x==y
for p in ['balance.json','field.json','certificate.json','margins.json','net.json','coast.json','scale.json']:
    match(json.loads(Path(p).read_text()),json.loads((Path(sys.argv[1])/p).read_text()))
PY
python plate.py
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS: native, Lean, Arb, ngspice, v3, autonomous charges, erasure repair, minimum rules, atlas and plate'
