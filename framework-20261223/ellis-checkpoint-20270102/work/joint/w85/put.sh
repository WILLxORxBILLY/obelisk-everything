#!/bin/bash
# builds the report folder of run 85, puts it on my branch's tree, adds the corrections, runs the replay there
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
perl -0pi w85/fix1.pl place/page.mjs twins/README.md reader/README.md "$W/SHARED.md" || exit 1
cd place || exit 1
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node ../w85/plates.mjs "$PWD" "$S/joint/w85/shots"
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
(lean Place.lean < /dev/null; echo "exit $?") > Place.log 2>&1
tail -2 Place.log
unset LEAN_PATH
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  perl ../w85/fix_short_75.pl < "$f" > ../w85/sh.txt && cp ../w85/sh.txt "$f" && echo "short ok"
done
grep -q "Ellis session, run 85" "$W/SHARED.md" || cat ../w85/shared.txt >> "$W/SHARED.md"
for n in place twins reader; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w85/sums_$n"; cp "../w85/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/place" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 90 bash replay.sh < /dev/null
echo "exit $?"
cd "$S/joint/wt" && git status --short
