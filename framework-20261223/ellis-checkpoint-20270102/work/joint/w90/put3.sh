#!/bin/bash
# run 90: says which premise of run 23 carries the distinction; only the report and its sums change
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/start" || exit 1
cat > ../w90/carry.txt <<'E'
**Which premise carries the distinction?** (Asked by the framework session.) It is line 1 of what run 23 lists as supplied: "three bare pairs, and one item that joins them". It has two halves.
- *The three bare pairs* bring the silence. Each side holds things that are other to each other, and the sides are silent to one another. That comes with the set-up: three places far apart. By themselves they are still links, in three parts that never meet.
- *The one item that joins them* is what no start of links has. The set-up does not give it. The number 2.77 does: without that item the count stays at 2.

So the silence is put in by hand, as the three places, and the join is read from nature. Neither comes out of the core. That two such halves are needed holds under run 23's own condition, that each side is a bare pair.

E
grep -q "Which premise carries the distinction" README.md || perl -0pi -e 'BEGIN{open(F,"<","../w90/carry.txt");local $/;$c=<F>;close F} s/(\*\*I had missed this in run 89\.\*\*)/$c$1/ or die 1' README.md || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w90/sums_start; cp ../w90/sums_start SHA256SUMS
cp README.md SHA256SUMS "$W/closure/start/"
(cd "$W/closure/start" && sha256sum -c SHA256SUMS --quiet && echo "sums ok")
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/start
printf '%s\n' "[skip ci] Run 90: names the premise that carries the distinction (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > ../w90/msg3.txt
git commit -q -F ../w90/msg3.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
echo "start local $(git rev-parse "HEAD:framework-20261223/closure/start") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="start").sha')"
git status --short | wc -l
