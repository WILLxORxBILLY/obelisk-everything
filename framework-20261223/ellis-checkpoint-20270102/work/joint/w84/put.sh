#!/bin/bash
# builds the report folder of run 84, puts it on my branch's tree, runs the replay there
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/reader" || exit 1
perl -0pi ../w84/fix5.pl atlas.src.html page.mjs || exit 1
sed -i 's/readers\.bin where :/count.bin where :/; s/readers\.bin gap   :/count.bin gap 8 10 12 14 :/' count.lean
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w84/shots" && node ../w84/plates.mjs "$PWD" "$S/joint/w84/shots"
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
(lean Reader.lean < /dev/null; echo "exit $?") > Reader.log 2>&1
tail -3 Reader.log
unset LEAN_PATH
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  perl ../w84/fix_short_74.pl < "$f" > ../w84/sh.txt && cp ../w84/sh.txt "$f" && echo "short ok"
done
grep -q "Ellis session, run 84" "$W/SHARED.md" || cat ../w84/shared.txt >> "$W/SHARED.md"
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w84/sums; cp ../w84/sums SHA256SUMS
mkdir -p "$W/closure/reader"; cp -r . "$W/closure/reader/"
cd "$W/closure/reader" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 90 bash replay.sh < /dev/null
echo "exit $?"
cd "$S/joint/wt" && git status --short
