#!/usr/bin/env bash
# Usage: bash native-build.sh /absolute/fresh/output [repo-root]
set -euo pipefail
dst=${1:?Pass a fresh absolute build directory}
repo=${2:-$(git rev-parse --show-toplevel)}
base=d92abba426b55635cc47e15e88d22c280556e9bf
rust=1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
core=obl-20261223/obl/obelisk-core-stand-in
[[ $dst == /* && ! -e $dst ]]
[[ $(git -C "$repo" rev-parse "$base:$rust") == fb4005dcd47245e9395014c049f1dfdba70d6698 ]]
[[ $(git -C "$repo" rev-parse "$base:$core") == d3fa6b7f50383c662c439463be8903eea9ac8aa5 ]]
mkdir -p "$dst/w/fundamental/rust" "$dst/obelisk-v8/rust/crates/obelisk-core"
git -C "$repo" archive "$base:$rust" | tar -xf - -C "$dst/w/fundamental/rust"
git -C "$repo" archive "$base:$core" | tar -xf - -C "$dst/obelisk-v8/rust/crates/obelisk-core"
cd "$dst/w/fundamental/rust"
rustc --version
cargo --version
cargo build --release --locked
echo "B=$PWD/target/release/obelisk-lang"
