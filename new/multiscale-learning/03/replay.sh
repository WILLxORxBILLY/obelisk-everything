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
cp *.py Exchange.lean matrices.json atlas.in "$work/"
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
lean Exchange.lean > lean.log
cmp lean.log "$src/lean.log"
python native.py > native.json
cmp Lift.obl "$src/Lift.obl"
cmp native.json "$src/native.json"
python counter.py > counter.json
cmp Counter.obl "$src/Counter.obl"
cmp counter.json "$src/counter.json"
python transfer.py > transfer.json
cmp Transfer.obl "$src/Transfer.obl"
cmp transfer.json "$src/transfer.json"
python certify.py > certificate.json
python audit.py > audit.json
python cascade.py > cascade.json
python analysis_checks.py > analysis_checks.json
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
for p in ['analysis_checks.json','certificate.json','audit.json','cascade.json']:
    match(json.loads(Path(p).read_text()),json.loads((Path(sys.argv[1])/p).read_text()))
PY
python plate.py
if [ "${CHECK_BROWSER:-0}" = 1 ]; then python browser_test.py; fi
echo 'PASS: native, Lean, transfer, quiet threshold, Arb, port-only write, sampled decisions, atlas and plate'
