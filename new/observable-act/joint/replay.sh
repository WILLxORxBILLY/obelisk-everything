#!/usr/bin/env bash
# Run from the extracted package or an isolated checkout. Originals are never rewritten.
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-$PWD}/observable.XXXXXXXX")
printf 'Staging in %s\n' "$work"
mkdir -p "$work/joint"
cp -r ../Atlas "$work/Atlas"
cp derive.py sources.json source_check.py controls.py population.py laws.py "$work/joint/"
cp -r data "$work/reference"
cd "$work"
(cd Atlas; sha256sum --quiet -c SHA256SUMS)
python3 -V
"${SWIFTC:-swiftc}" --version
rustc --version
export FINITE="$work/finite" CARGO_TARGET_DIR="$work/build" OBL="$work/build/debug/obelisk-lang"
bash Atlas/src/core/build.sh "$FINITE"
cargo build --locked --quiet --manifest-path Atlas/src/engine/w/fundamental/rust/Cargo.toml
cp -r Atlas/evidence baseline
python3 Atlas/src/verify.py
python3 Atlas/src/adaptive.py
python3 Atlas/src/experiment.py > old.log
python3 Atlas/src/audit.py > audit.log
tail -4 audit.log
diff -qr baseline Atlas/evidence --exclude=run.txt --exclude=audit.txt
cd joint
python3 derive.py
python3 source_check.py
python3 laws.py
python3 controls.py
python3 population.py
diff -qr ../reference data
echo 'PASS original and joint machine records byte identical, excluding console logs'
