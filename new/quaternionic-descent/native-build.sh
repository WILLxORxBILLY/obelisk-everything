#!/bin/sh
# Rebuild in a fresh directory. Leaves archive and all path dependencies intact.
set -eu
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
root="$here/../.."
work=${1:?Pass an empty or nonexistent scratch directory}
mkdir -p "$work"
work=$(CDPATH='' cd -- "$work" && pwd)
mkdir "$work/compiler" "$work/compiler/v8"
cp -R "$root/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust" "$work/compiler/rust"
cp -R "$root/obl-20261223/obl/obelisk-core-stand-in" "$work/compiler/v8/obelisk-core"
cd "$work/compiler/rust"
sed -i 's|../../../obelisk-v8/rust/crates/obelisk-core|../v8/obelisk-core|' Cargo.toml
cargo build --locked --release
printf '%s\n' "$work/compiler/rust/target/release/obelisk-lang"
