#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-$PWD/..}/primitive.XXXXXXXX")
echo "Staging in $work"
mkdir -p "$work"/{boundary,primitive,joint}
cp ../joint/derive.py "$work/joint/"
cp ../boundary/{receipt,synthesis}.py "$work/boundary/"
cp -r ../Atlas "$work/"
cp *.py *.lean *.txt embed.cpp "$work/primitive/"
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
cd primitive
for mod in Bare Single Path;do
  lean "$mod.lean" > "$mod.log"
  cat "$mod.log"
  if grep -E 'sorryAx|ofReduceBool|warning:|error:' "$mod.log";then exit 1;fi
done
for program in bare layers single tree universal;do
  python3 "$program.py"
done
diff -qr ../expected data
echo 'PASS. Native programs, reversed judgments, Core, Lean and all exact data.'
if [[ ${SEARCH:-0} == 1 ]]; then
  g++ --version |head -1
  g++ -std=c++17 -O3 embed.cpp -o embed
  python3 tree.py --input > tree.in
  ./embed 5 < tree.in > dedicated.out 2> dedicated.log
  cmp dedicated.out certificate.txt
  ./embed 13 3 < tree.in > shared.out 2> shared.log
  cmp shared.out mixed.txt
  echo 'PASS. Both optimizer certificates regenerated exactly.'
fi
