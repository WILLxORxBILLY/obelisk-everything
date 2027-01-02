#!/bin/bash
# a limit added to the text of runs 85 and 86: sums, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
perl -0pi w86/fix4.pl grain/README.md place/README.md "$W/SHARED.md" || exit 1
for n in grain place; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w86/sums_$n"; cp "../w86/sums_$n" SHA256SUMS
  cp README.md SHA256SUMS "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$S/joint/wt" || exit 1
git diff --stat
git add framework-20261223/closure/grain framework-20261223/closure/place framework-20261223/SHARED.md
git commit -q -F ../w86/msg2.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in grain place; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
