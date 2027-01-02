#!/bin/bash
# run 90: "told apart" means by a comparison; names the second route; only text and sums change
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/start" || exit 1
grep -q "by a comparison" README.md || perl -0pi -e 's/(\*\*To join three sides\*\* means: a thing is other to three things that are silent to each other and told apart\.)/$1 Told apart **by a comparison**, that is by what they mean: something that is made is other to the one and silent to the other. Which start things went in does not count. That would tell apart two links between the same two points too, and no comparison does. (Pinned down by the Lincoln session. The proofs here use comparisons only.)/ or die 1; s/(For any number of items it is known\. \[Standard: Brown and Humphries 1986, not read; see run 32\])/$1\n\n**A second route, by another session.** The Lincoln session looks for one pattern of six things, E6, and finds it in every square net of places and in no start of links. [Reported to me, not opened] It picks the same nets as the test here. And it adds a point that I had not: that a start is made of links can be found wrong by what is made, and never shown right by a finite past./ or die 2' README.md || exit 1
grep -q "told apart by a comparison" "$W/SHARED.md" || perl -0pi -e 's/\(is other to three things that are silent to each other and told apart\)/(is other to three things that are silent to each other and told apart by a comparison)/ or die 3' "$W/SHARED.md" || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w90/sums_start; cp ../w90/sums_start SHA256SUMS
cp README.md SHA256SUMS "$W/closure/start/"
(cd "$W/closure/start" && sha256sum -c SHA256SUMS --quiet && echo "sums ok")
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/start framework-20261223/SHARED.md
printf '%s\n' "[skip ci] Run 90: told apart means by a comparison; names the second route (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > ../w90/msg4.txt
git commit -q -F ../w90/msg4.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
echo "start local $(git rev-parse "HEAD:framework-20261223/closure/start") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="start").sha')"
git status --short | wc -l
