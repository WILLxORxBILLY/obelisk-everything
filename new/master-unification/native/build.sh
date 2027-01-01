#!/usr/bin/env bash
# Run from anywhere. Inputs are the Obelisk Git repository and an empty scratch directory.
set -euo pipefail
repo=$(cd "$1" && git rev-parse --show-toplevel)
dest=$(mkdir -p "$2" && cd "$2" && pwd)
test -z "$(ls -A "$dest")" || { echo 'Supply an empty build directory.' >&2; exit 2; }
pin=d92abba426b55635cc47e15e88d22c280556e9bf
reader=1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
space=obl-20261223/obl/obelisk-core-stand-in
core=3-studies/apps-and-tools/earlier/obelisk-core/Sources
project=$dest/w/fundamental/rust
sub=$dest/obelisk-v8/rust/crates/obelisk-core
mkdir -p "$project/src" "$sub/src" "$dest/swift"
extract(){
  git -C "$repo" show "$pin:$1" > "$2"
  echo "$(sha256sum "$2"|cut -c1-64)  $1"
}
for f in Cargo.lock Cargo.toml src/{ast,checker,codegen,dictionary,engine,lean_cert,lib,main,parser}.rs; do
  extract "$reader/$f" "$project/$f"
done
for f in Cargo.toml src/lib.rs; do extract "$space/$f" "$sub/$f"; done
for f in Wire Sign Finite; do extract "$core/$f.swift" "$dest/swift/$f.swift"; done
# Reuse the reviewed JSONL driver as text in this folder, from f3f5749e, see README.
cp "$(dirname "$0")/main.swift" "$dest/swift/main.swift"
sed -i -e 's/^import Darwin$/import Glibc/' -e 's/Darwin\.read(/Glibc.read(/' "$dest/swift/Wire.swift"
cd "$dest"
cargo --version
rustc --version
swiftc --version
cargo build --locked --manifest-path "$project/Cargo.toml"
cp "$project/target/debug/obelisk-lang" obelisk-lang
swiftc -swift-version 5 -O -module-cache-path "$dest/swift/cache" -module-name ObeliskFinite \
  -o finite swift/{Wire,Sign,Finite,main}.swift
echo 'Both readers ready.'
