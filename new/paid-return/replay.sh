#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-$PWD/..}/paid.XXXXXXXX")
echo "Staging $work"
mkdir -p "$work"/{paid-return,observable-loop,observable-act/{boundary,joint,regeneration}}
cp ../observable-act/boundary/receipt.py "$work/observable-act/boundary/"
cp ../observable-act/joint/derive.py "$work/observable-act/joint/"
cp -r ../observable-act/Atlas "$work/observable-act/"
cp ../observable-loop/{base,gate}.py "$work/observable-loop"
cp *.py lab.template Paid.lean "$work/paid-return"
cp -r data *.log Paths.lean Return.html "$work/"
cd "$work"
base=observable-act/Atlas
(cd "$base"; sha256sum --quiet -c SHA256SUMS)
export FINITE="$work/finite" CARGO_TARGET_DIR="$work/build" OBL="$work/build/debug/obelisk-lang"
python3 -V
rustc --version
"${SWIFTC:-swiftc}" --version
lean --version
bash "$base/src/core/build.sh" "$FINITE"
cargo build --locked --quiet --manifest-path "$base/src/engine/w/fundamental/rust/Cargo.toml"
cd paid-return
for f in repair certificate service controls transfer lab;do python3 "$f.py";done
cmp Paths.lean ../Paths.lean
cmp Return.html ../Return.html
for f in Paid Paths; do
 lean "$f.lean" >"$f.log"
 cat "$f.log"
 if grep -E 'sorryAx|warning:|error:' "$f.log";then exit 1;fi
 cmp "$f.log" "../$f.log"
done
diff -qr ../data data
echo "PASS. Native, reversed controls, Swift Core, Lean and exact data."
