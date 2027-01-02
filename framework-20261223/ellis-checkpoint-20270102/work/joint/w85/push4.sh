#!/bin/bash
# run 85 narrowed: text in all places, program, log, sums, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
mkdir -p w85/try; cp place/README.md w85/try/place_README.md
perl -0pi w85/fix5.pl place/README.md place/replay.sh twins/README.md reader/README.md "$W/SHARED.md" "$W/related/ELLIS-short.md" "$S/list/SHORT.md" || exit 1
cp w85/rows4.lean place/rows.lean
(grep -v "depth 6," w85/c3.log; grep -v "depth 6," w85/c8.log) > place/closed.log
for n in place twins reader; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w85/sums_$n"; cp "../w85/sums_$n" SHA256SUMS
  cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/place" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 105 bash replay.sh < /dev/null || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/place framework-20261223/closure/twins framework-20261223/closure/reader framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w85/msg4.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in place twins reader; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
