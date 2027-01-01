#!/usr/bin/env bash
# Run from the Git checkout. Give a fresh directory and optionally a checked Chain cache.
set -euo pipefail
cd "$(dirname "$0")"
mkdir "${1:?need a fresh build directory}"
dest=$(realpath "$1")
bp=5a8f616930531aa8a045c90148ec1ff682c5fbce
chain=0915b42525b9813d12ab2dc58effe1f08fc95a93:algorithm-20261223/checks/lean
git show "$bp:new/blueprint-dec21/archive/engine.sha256" > "$dest/engine.sha256"
python3 - "$dest" <<'PY'
import hashlib,pathlib,subprocess,sys
d=pathlib.Path(sys.argv[1])
for line in (d/'engine.sha256').read_text().splitlines():
    h,path=line.split()
    b=subprocess.check_output(['git','show','40b85a58275272ba094c78797fd6b204e1c877b2:'+path])
    if hashlib.sha256(b).hexdigest()!=h:raise ValueError(path)
    f=(d/'engine'/('w/fundamental' if 'fundamental-' in path else 'obelisk-v8/rust/crates/obelisk-core')).joinpath(*path.split('/')[3:])
    f.parent.mkdir(exist_ok=True,parents=True)
    f.write_bytes(b)
PY
(cd "$dest/engine/w/fundamental/rust" && cargo build --release --locked)
mkdir -p "$dest/core/upstream"
for f in main.swift upstream/{Wire,Sign,Finite}.swift UPSTREAM.sha256 smoke.py smoke.log; do
  git show "$bp:new/blueprint-derive/core/$f" > "$dest/core/$f"
done
(
 cd "$dest/core"
 sha256sum -c UPSTREAM.sha256
 sed -e 's/^import Darwin$/import Glibc/' -e 's/Darwin\.read(/Glibc.read(/' upstream/Wire.swift > Wire.swift
 swiftc -swift-version 5 -O -module-cache-path "$dest/cache" -module-name ObeliskFinite -o "$dest/finite" Wire.swift upstream/Sign.swift upstream/Finite.swift main.swift
 python3 -B smoke.py "$dest/finite" | diff -u smoke.log -
)
git show "$chain/Chain.lean" > "$dest/Chain.lean"
git show "$chain/Chain.log" > "$dest/reference.log"
if [[ $# == 2 ]]; then
  cmp "$dest/Chain.lean" "$2/Chain.lean"
  cp "$2/Chain.olean" "$2/Chain.out" "$dest/"
else
  (cd "$dest" && lean -o Chain.olean Chain.lean > Chain.out)
fi
cmp "$dest/reference.log" "$dest/Chain.out"
echo "Built in $dest"
