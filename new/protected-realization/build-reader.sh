#!/bin/sh
# Run inside this checkout with a fresh scratch directory argument.
set -eu
root=$(git rev-parse --show-toplevel)
d=${1:?fresh scratch path}
mkdir -p "$d"
test ! -e "$d/reader" && test ! -e "$d/core" || exit 1
cp -R "$root/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust" "$d/reader"
cp -R "$root/obl-20261223/obl/obelisk-core-stand-in" "$d/core"
sed -i 's|../../../obelisk-v8/rust/crates/obelisk-core|../core|' "$d/reader/Cargo.toml"
cargo build --release --locked --manifest-path "$d/reader/Cargo.toml"
