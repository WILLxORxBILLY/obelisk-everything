#!/bin/bash
# run 104: report folder, notes, shared ledger, short list, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
if ! [ -f room/replay.sh ]; then cp w104/replay_from.sh room/replay.sh; perl -0pi w104/prep.pl room/replay.sh || exit 1; fi
bash w104/build.sh || exit 1
grep -q "Run 104" hold/README.md || perl -0pi w104/prep.pl hold/README.md || exit 1
grep -q "Settled by run 104" "$W/SHARED.md" || perl -0pi w104/prep.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/room/README.md" "$f" || { perl -0pi w104/prep.pl "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 104" "$W/SHARED.md" || cat w104/shared.txt >> "$W/SHARED.md"
for n in room hold; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w104/sums_$n"; cp "../w104/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/room" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 70 bash replay.sh < /dev/null > "$S/joint/w104/replay.out"; r=$?
cat "$S/joint/w104/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w104/replay.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/room framework-20261223/closure/hold framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w104/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in room hold; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
