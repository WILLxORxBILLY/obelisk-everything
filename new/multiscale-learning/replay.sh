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
export PYTHONPATH=$repo/6-older/20261222-repo-obelisk-v3
mkdir -p "$work/a/b" "$work/obelisk-v8/rust/crates"
cp -R "$repo/$lang/fundamental-9d56c052/rust" "$work/a/b/"
cp -R "$repo/obl-20261223/obl/obelisk-core-stand-in" "$work/obelisk-v8/rust/crates/obelisk-core"
cp *.py Scale.lean atlas.in "$work/"
cd "$work"
cargo --version
rustc --version
lean --version
python --version
python -c 'import scipy,numpy,matplotlib; print(scipy.__version__,numpy.__version__,matplotlib.__version__)'
if [ -d "$src/support/vendor" ]; then
  mkdir -p .cargo
  printf '[source.crates-io]\nreplace-with = "local"\n[source.local]\ndirectory = "%s"\n' "$src/support/vendor" > .cargo/config.toml
  export CARGO_NET_OFFLINE=true
fi
cargo build --locked --manifest-path a/b/rust/Cargo.toml
export PATH="$work/a/b/rust/target/debug:$PATH"
obelisk-lang dict > dictionary.json
python -c 'import json; d=json.load(open("dictionary.json"))["payload"]["result"]; assert len(d["entries"])==d["word_count"]==32'
lean Scale.lean > lean.log
cmp lean.log "$src/lean.log"
python finite.py > finite.json
cmp Scale.obl "$src/Scale.obl"
cmp finite.json "$src/finite.json"
python audit.py > audit.json
cmp audit.json "$src/audit.json"
python geometry.py > geometry.json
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
match(json.loads(Path('geometry.json').read_text()),json.loads((Path(sys.argv[1])/'geometry.json').read_text()))
PY
python plate.py
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS: native, Lean, separate enumeration, geometry, atlas and plate'
