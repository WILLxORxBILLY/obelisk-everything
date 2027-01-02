#!/bin/bash
# the addition of run 84: text, proof log, sums, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/reader" || exit 1
perl -0pi ../w84/fix7.pl README.md "$W/SHARED.md" || exit 1
cp ../w84/Reader3.lean Reader.lean
(export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
 LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
 (lean Reader.lean < /dev/null; echo "exit $?") > Reader.log 2>&1)
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w84/sums; cp ../w84/sums SHA256SUMS
cp README.md Reader.lean Reader.log SHA256SUMS "$W/closure/reader/"
cd "$W/closure/reader" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/reader framework-20261223/SHARED.md
git commit -q -F ../w84/msg2.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
echo "local $(git rev-parse HEAD:framework-20261223/closure/reader) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="reader").sha')"
git status --short | wc -l
