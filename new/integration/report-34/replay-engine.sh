#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
root=$(cd ../../..;pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
if [[ -d $root/engine ]];then
  base=$root
else
  base=$work
  while read -r sha path;do
    case "$path" in
        engine/w/fundamental/rust/*) source="1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/${path#engine/w/fundamental/rust/}";;
        engine/obelisk-v8/rust/crates/obelisk-core/*) source="obl-20261223/obl/obelisk-core-stand-in/${path#engine/obelisk-v8/rust/crates/obelisk-core/}";;
        *) exit 2;;
    esac
    mkdir -p "$base/$(dirname "$path")"
    git -C "$root" show "d92abba426b55635cc47e15e88d22c280556e9bf:$source" >"$base/$path"
  done <inputs/engine.txt
fi
(cd "$base";sha256sum -c "$here/inputs/engine.txt")
export CARGO_TARGET_DIR="$work/target" OBELISK="$work/target/release/obelisk-lang"
rustc --version
cargo build --release --locked --manifest-path "$base/engine/w/fundamental/rust/Cargo.toml"
bash verify.sh "$@"
