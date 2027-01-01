#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-$PWD/..}/regeneration.XXXXXXXX")
echo "Staging in $work"
mkdir -p "$work"/{boundary,regeneration,joint}
cp ../joint/derive.py "$work/joint/"
cp ../boundary/receipt.py "$work/boundary/"
cp -r ../Atlas "$work/"
cp *.py *.lean "$work/regeneration/"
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
cd regeneration
for mod in Cell Wave Clock;do
  lean "$mod.lean" > "$mod.log"
  cat "$mod.log"
  if grep -E 'sorryAx|ofReduceBool|warning:|error:' "$mod.log";then exit 1;fi
done
for program in cell phase wave tape orders clock limits seed;do
  python3 "$program.py"
done
diff -qr ../expected data
echo 'PASS. Native programs, reversed judgments, Core, Lean and all exact data.'
