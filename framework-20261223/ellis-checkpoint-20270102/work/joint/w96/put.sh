#!/bin/bash
# run 96: report folder, notes, shared ledger, short list, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
if ! [ -f onei/replay.sh ]; then cp w96/replay_from.sh onei/replay.sh; perl -0pi w96/prep.pl onei/replay.sh || exit 1; fi
bash w96/build.sh || exit 1
grep -q "Run 96" judge/README.md || perl -0pi w96/prep.pl judge/README.md || exit 1
grep -q "Settled by run 96" "$W/SHARED.md" || perl -0pi w96/prep.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/onei/README.md" "$f" || { perl -0pi w96/prep.pl "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 96" "$W/SHARED.md" || cat w96/shared.txt >> "$W/SHARED.md"
for n in onei judge; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w96/sums_$n"; cp "../w96/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/onei" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 70 bash replay.sh < /dev/null > "$S/joint/w96/replay.out"; r=$?
cat "$S/joint/w96/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w96/replay.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/onei framework-20261223/closure/judge framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w96/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in onei judge; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
