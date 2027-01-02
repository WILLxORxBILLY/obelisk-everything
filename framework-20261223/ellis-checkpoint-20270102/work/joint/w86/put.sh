#!/bin/bash
# run 86: report folder, corrections, sums, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
perl -0pi w86/fix3.pl grain/atlas.src.html place/README.md "$W/SHARED.md" || exit 1
cp w86/Grain.log grain/Grain.log
(cd grain && node page.mjs) || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  perl w86/fix_short_76.pl < "$f" > w86/sh.txt && cp w86/sh.txt "$f" && echo "short ok"
done
grep -q "Ellis session, run 86" "$W/SHARED.md" || cat w86/shared.txt >> "$W/SHARED.md"
for n in grain place; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w86/sums_$n"; cp "../w86/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/grain" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 100 bash replay.sh < /dev/null || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/grain framework-20261223/closure/place framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w86/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in grain place; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
