#!/bin/bash
# the correction to runs 94 and 95 after the Pusey session: texts, build, sums, both replays, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
sed -i 's/nil("compare(e, ca)" == "" ? "" : vs("e", "a", "b"))/nil(vs("e", "a", "b"))/' judge/judge_obl.awk
grep -q "Corrected the same hour" judge/README.md || perl -0pi w95/fix1.pl judge/README.md || exit 1
grep -q "Corrected the same day, after the Pusey" answer/README.md || perl -0pi w95/fix1.pl answer/README.md || exit 1
grep -q "That is an asking as far as comparing" answer/Write.lean || perl -0pi w95/fix1.pl answer/Write.lean || exit 1
grep -q "Corrected after the Pusey session" "$W/SHARED.md" || perl -0pi w95/fix1.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do grep -q "strictly nothing can be written down there" "$f" || perl -0pi w95/fix1.pl "$f" || exit 1; done
cp w95/writes.mjs judge/; (cd judge && node writes.mjs > writes.log); sed -i 's/for f in judge;/for f in judge writes;/g' judge/replay.sh
bash w95/build.sh | head -3
for n in judge answer; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w95/sums_$n"; cp "../w95/sums_$n" SHA256SUMS; cp -r . "$W/closure/$n/"
done
export OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib"
for n in judge answer; do (cd "$W/closure/$n" && timeout 90 bash replay.sh < /dev/null > "$S/joint/w95/replay_$n.out"; echo "exit $?" >> "$S/joint/w95/replay_$n.out") & done; wait
for n in judge answer; do echo "== $n"; cat "$S/joint/w95/replay_$n.out"; echo "ok lines: $(grep -c '^ok' "$S/joint/w95/replay_$n.out")"; grep -q "^exit 0" "$S/joint/w95/replay_$n.out" || exit 1; done
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/judge framework-20261223/closure/answer framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w95/msg2.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD); echo "$H"
for n in judge answer; do echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"; done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
