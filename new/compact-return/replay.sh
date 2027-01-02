#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-$PWD/..}/custody.XXXXXXXX")
echo "Staging $work"
mkdir -p "$work"/{compact-return,paid-return,observable-loop,observable-act/{boundary,joint,regeneration}}
cp ../observable-act/boundary/receipt.py "$work/observable-act/boundary/"
cp ../observable-act/joint/derive.py "$work/observable-act/joint/"
cp -r ../observable-act/Atlas "$work/observable-act/"
cp ../observable-loop/{base,gate}.py "$work/observable-loop"
cp ../paid-return/{Paid.lean,repair.py} "$work/paid-return"
cp *.py "$work/compact-return"
cp -r data *.lean *.log "$work/"
if test -f lab.template;then cp lab.template "$work/compact-return";cp Lab.html "$work";fi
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
cd compact-return
for f in transfer adaptive event charge lean formal;do python3 "$f.py";done
check_proof(){
 cmp "$1.lean" "../$1.lean"
 lean "$1.lean" > "$1.log"
 cat "$1.log"
 if grep -E 'sorryAx|ofReduceBool|warning:|error:' "$1.log";then exit 1;fi
 cmp "$1.log" "../$1.log"
}
check_proof Routes &
routes=$!
check_proof Record &
record=$!
python3 native.py
python3 independent.py
if test -f lab.template;then python3 lab.py;cmp Lab.html ../Lab.html;fi
wait "$routes";wait "$record"
diff -qr ../data data
echo "PASS. Native, reversed controls, Swift Core, independent audit and Lean."
