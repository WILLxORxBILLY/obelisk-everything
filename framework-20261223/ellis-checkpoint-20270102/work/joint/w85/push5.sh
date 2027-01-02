#!/bin/bash
# last wording of run 85: page rebuilt, sums, the parts of the replay that it touches, commit on my own branch, push, compare
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/place" || exit 1
perl -0pi ../w85/fix6.pl README.md atlas.src.html || exit 1
node page.mjs || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w85/sums; cp ../w85/sums SHA256SUMS
cp README.md atlas.src.html atlas.html SHA256SUMS "$W/closure/place/"
cd "$W/closure/place" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" timeout 50 bash replay.sh < /dev/null || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/place
git commit -q -F ../w85/msg5.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
echo "local $(git rev-parse HEAD:framework-20261223/closure/place) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="place").sha')"
git status --short | wc -l
