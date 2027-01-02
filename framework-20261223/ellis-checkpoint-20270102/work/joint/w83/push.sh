#!/bin/bash
# commits what is staged for closure/ on my own branch, pushes it, compares the trees
cd /tmp/claude-0/s/918595366302/scratchpad/joint/wt || exit 1
git add framework-20261223/closure/rings framework-20261223/closure/twins framework-20261223/SHARED.md
git commit -q -F ../w83/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in rings twins; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
