#!/bin/bash
# the count for a start of places: text, program, logs, sums, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/place" || exit 1
perl -0pi ../w85/fix3.pl README.md replay.sh "$W/SHARED.md" || exit 1
cp ../w85/sets.lean sets.lean
(cat ../w85/s1.log; grep -v "depth 10" ../w85/s2.log; grep -v "depth 10" ../w85/s3.log) > sets.log
(cat ../w85/s2.log ../w85/s3.log) | grep "depth 10" > sets10.log
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w85/sums; cp ../w85/sums SHA256SUMS
cp -r . "$W/closure/place/"
cd "$W/closure/place" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 100 bash replay.sh < /dev/null || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/place framework-20261223/SHARED.md
git commit -q -F ../w85/msg3.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
echo "local $(git rev-parse HEAD:framework-20261223/closure/place) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="place").sha')"
git status --short | wc -l
