#!/bin/sh
# From the field-acquisition directory with the matching archive tree available.
set -eu
root=${ROOT:-../..}
f="$root/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052"
: "${W:?set W to an empty absolute build directory}"
mkdir -p "$W/w/fundamental" "$W/obelisk-v8/rust/crates"
cp -R "$f/rust" "$W/w/fundamental/"
cp -R "$root/obl-20261223/obl/obelisk-core-stand-in" "$W/obelisk-v8/rust/crates/obelisk-core"
CARGO_TARGET_DIR="$W/target" cargo build --release --locked --manifest-path "$W/w/fundamental/rust/Cargo.toml"
"$W/target/release/obelisk-lang" dict > "$W/dict.json"
cmp "$W/dict.json" "$f/certs/dictionary.receipt.json"
