#!/bin/bash
# run 94: report folder, notes, shared ledger, short list, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
if ! [ -f answer/replay.sh ]; then cp minus/replay.sh answer/replay.sh; perl -0pi w94/prep.pl answer/replay.sh || exit 1; fi
bash w94/build.sh || exit 1
grep -q "Run 94" minus/README.md || perl -0pi w94/prep.pl minus/README.md || exit 1
grep -q "Settled by run 94" "$W/SHARED.md" || perl -0pi w94/prep.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/answer/README.md" "$f" || { perl -0pi w94/prep.pl "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 94" "$W/SHARED.md" || cat w94/shared.txt >> "$W/SHARED.md"
for n in answer minus; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w94/sums_$n"; cp "../w94/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/answer" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 70 bash replay.sh < /dev/null > "$S/joint/w94/replay.out"; r=$?
cat "$S/joint/w94/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w94/replay.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/answer framework-20261223/closure/minus framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w94/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in answer minus; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
