#!/bin/bash
# the addition of run 85: text, proof, sums, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/place" || exit 1
perl -0pi ../w85/fix2.pl README.md "$W/SHARED.md" || exit 1
cp ../w85/Place2.lean Place.lean; cp ../w85/Place2.log Place.log
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w85/sums; cp ../w85/sums SHA256SUMS
cp README.md Place.lean Place.log SHA256SUMS "$W/closure/place/"
cd "$W/closure/place" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/place framework-20261223/SHARED.md
git commit -q -F ../w85/msg2.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
echo "local $(git rev-parse HEAD:framework-20261223/closure/place) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="place").sha')"
git status --short | wc -l
