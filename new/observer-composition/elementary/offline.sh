#!/usr/bin/env bash
# Invoked from the exported source archive. Keep the checked files immutable.
set -euo pipefail
cd "$(dirname "$0")/../../.."
root=$PWD
test -f MANIFEST.sha256
sha256sum --check --quiet MANIFEST.sha256
echo 'Archive manifest verified.'
work=$(mktemp -d)
echo "Replaying in $work"
export CARGO_NET_OFFLINE=true CARGO_TARGET_DIR="$work/target"
unset CHECK_REFS
(
  cd "$root/w/fundamental/rust"
  rustc --version
  cargo --version
  cargo build --release --frozen
)
export B="$CARGO_TARGET_DIR/release/obelisk-lang"
cp -R "$root/new/observer-composition" "$work/observer-composition"
cd "$work/observer-composition"
sha256sum --check --quiet SHA256SUMS
bash elementary/verify.sh | tee "$work/replay.log"
echo "Replayed results and regenerated figures in $work"
