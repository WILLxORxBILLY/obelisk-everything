#!/bin/bash
# adds the exchange of thing and record to run 99, mends run 98, replays, commits on my own branch, pushes, compares
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
for f in share/README.md corner/README.md "$W/SHARED.md"; do grep -q "is called time is" "$f" || { perl -0pi w99/fix2.pl "$f" || exit 1; echo "mended $f" | sed 's#.*/joint/wt/##'; }; done
bash w99/build.sh > w99/build.out 2>&1 || { tail -5 w99/build.out; exit 1; }
for n in share corner; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w99/sums_$n"; cp "../w99/sums_$n" SHA256SUMS; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/share" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null; r=$?; echo "exit $r"; [ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/share framework-20261223/closure/corner framework-20261223/SHARED.md
git commit -q -m "[skip ci] Run 99 corrected: for one who has read the answer the three sure things are alike, and which is called time is a name (Ellis session)" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU"
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD); echo "$H remote $(git ls-remote origin claude/ellis-least-gap-20270101 | cut -f1)"
for n in share corner; do echo "$n $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"; done
git status --short | wc -l; git -C /home/user/obelisk-everything status --short | wc -l
