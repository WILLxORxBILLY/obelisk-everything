#!/bin/bash
# commits run 87 on my own branch, pushes it, compares the trees
cd /tmp/claude-0/s/918595366302/scratchpad/joint/wt || exit 1
git add framework-20261223/closure/forced framework-20261223/closure/rings framework-20261223/closure/reader framework-20261223/closure/grain framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w87/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in forced rings reader grain; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
