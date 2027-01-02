#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
root=$(cd ../.. && pwd)
work=$(mktemp -d "${TMPDIR:-/tmp}/fusion.XXXXXXXX")
echo "Build directory $work" >&2
f="$root/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052"
mkdir -p "$work/w/fundamental" "$work/obelisk-v8/rust/crates"
cp -R "$f/rust" "$work/w/fundamental/"
cp -R "$root/obl-20261223/obl/obelisk-core-stand-in" "$work/obelisk-v8/rust/crates/obelisk-core"
export CARGO_TARGET_DIR="$work/target"
cargo build --locked --manifest-path "$work/w/fundamental/rust/Cargo.toml"
export OBELISK_LANG="$work/target/debug/obelisk-lang"
"$OBELISK_LANG" dict > "$work/dict"
cmp "$f/certs/dictionary.receipt.json" "$work/dict"
echo "Dictionary matches."
python3 -V
cargo -V
rustc -V
lean --version
python3 replay.py
python3 controls.py
python3 perfect.py
python3 nine.py
python3 geometry.py
python3 root_checks.py
python3 audit.py
python3 residue.py
python3 orbit.py
python3 primary.py
python3 pivot.py
python3 brackets.py
python3 test_radial.py
python3 test_interval.py
python3 modes.py
python3 mixed.py
python3 law.py
python3 strata.py
python3 native.py
sh proofs.sh
python3 test_atlas.py
python3 test_paths.py
python3 test_nine.py
python3 test_roots.py
cp typeset.py GLOBAL.md SCREENS.md BLOWUP.md COVER-TREES.md YANG-AUDIT.md SEWING.md PIVOT.md FORCE.md BRIDGE.md EXCHANGE.md HARMONIC.md POLAR.md PERIOD.md METRIC.md VARIATION.md REFEREE.md AUDIT.md NINE.md NINE-CHECKS.md THICKENING.md "$work"
(cd "$work" && python3 typeset.py)
cmp "$work/nine.pdf" nine.pdf
echo "Nine-strand typeset proof matches."
cp plate.py paths.py replay.py "$work"
(cd "$work" && python3 plate.py && python3 paths.py)
cmp "$work/plate.pdf" plate.pdf
cmp "$work/plate.svg" plate.svg
cmp "$work/paths.pdf" paths.pdf
cmp "$work/paths.svg" paths.svg
echo "Plate files match."
python3 stress.py
