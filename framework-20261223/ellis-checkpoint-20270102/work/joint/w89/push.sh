#!/bin/bash
# run 89: the correction in two reports and the ledger, sums, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
grep -q "wrongly called" forced/README.md || perl -0pi w89/fix_pos.pl forced/README.md || exit 1
grep -q "Lincoln session" four/README.md || perl -0pi w89/fix_pos.pl four/README.md || exit 1
grep -q "more than no names (run 89" "$W/SHARED.md" || perl -0pi -e 's/(- \*\*Next:\*\* is the start made of links or of places\?)/- **Correction to run 87:** "no place has a position" is more than no names (run 89, after the Lincoln session: names_free_but_moves). It is a supplied demand. Counts and proofs are not touched.\n$1/ or die 1' "$W/SHARED.md" || exit 1
for n in four forced; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w89/sums_$n"; cp "../w89/sums_$n" SHA256SUMS
  cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/four framework-20261223/closure/forced framework-20261223/closure/time framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w89/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in four forced time; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
