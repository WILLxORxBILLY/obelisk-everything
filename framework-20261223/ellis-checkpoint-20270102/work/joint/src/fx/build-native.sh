#!/usr/bin/env bash
# From a Git checkout, pass a fresh path for the independent native build.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
base=d92abba426b55635cc47e15e88d22c280556e9bf
rust=1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
stand=obl-20261223/obl/obelisk-core-stand-in
dst=${1:?pass a fresh absolute directory}
[[ $dst == /* && ! -e $dst ]]
test "$(git rev-parse "$base:$rust")" = fb4005dcd47245e9395014c049f1dfdba70d6698
test "$(git rev-parse "$base:$stand")" = d3fa6b7f50383c662c439463be8903eea9ac8aa5
mkdir -p "$dst/w/fundamental/rust" "$dst/obelisk-v8/rust/crates/obelisk-core"
git archive "$base:$rust" | tar -xf - -C "$dst/w/fundamental/rust"
git archive "$base:$stand" | tar -xf - -C "$dst/obelisk-v8/rust/crates/obelisk-core"
cd "$dst/w/fundamental/rust"
rustc --version
cargo --version
cargo build --locked
echo "B=$PWD/target/debug/obelisk-lang"
