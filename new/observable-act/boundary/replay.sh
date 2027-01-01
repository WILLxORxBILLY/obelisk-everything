#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-$PWD/..}/receipt.XXXXXXXX")
echo "Build directory: $work"
mkdir -p "$work/boundary/data" "$work/joint"
cp ../joint/derive.py "$work/joint/"
cp -r ../Atlas "$work/"
cp *.py *.lean "$work/boundary/"
cp -r data "$work/expected"
cd "$work"
(cd Atlas && sha256sum --quiet -c SHA256SUMS)
export FINITE="$work/finite" CARGO_TARGET_DIR="$work/build" OBL="$work/build/debug/obelisk-lang"
python3 -V
rustc --version
"${SWIFTC:-swiftc}" --version
lean --version
bash Atlas/src/core/build.sh "$FINITE"
cargo build --locked --quiet --manifest-path Atlas/src/engine/w/fundamental/rust/Cargo.toml
cd boundary
export LEAN_PATH=$PWD
for mod in Receipt Gate Drive Landscape; do
  lean -o "$mod.olean" "$mod.lean" > "$mod.log"
  cat "$mod.log"
  if grep -E 'sorryAx|ofReduceBool|warning:|error:' "$mod.log";then exit 1;fi
done
for program in receipt synthesis native_gate flow anonymous landscape; do
  python3 "$program.py"
done
diff -qr ../expected data
echo "PASS. All formal files checked, native judgments reversed, exact data replayed byte for byte."
