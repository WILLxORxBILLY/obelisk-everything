#!/bin/bash
# run 90: the sharper premise in proof and text, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
if ! grep -q pairs_alike w90/Start.lean; then
  perl -0pi w90/fix_pairs.pl w90/Start.lean start/atlas.src.html start/README.md "$W/SHARED.md" "$W/related/ELLIS-short.md" list/SHORT.md ../list/SHORT.md 2> w90/perl.err
  grep -v "Can't open list" w90/perl.err
fi
(cd w90; LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH; (timeout 60 lean Start.lean < /dev/null; echo "exit $?") > Start.log 2>&1)
cat w90/Start.log
[ "$(tail -1 w90/Start.log)" = "exit 0" ] && ! grep -q "sorry" w90/Start.log || exit 1
bash w90/build.sh || exit 1
cd start || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w90/sums_start; cp ../w90/sums_start SHA256SUMS
cp -r . "$W/closure/start/"
cd "$W/closure/start" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 70 bash replay.sh < /dev/null > "$S/joint/w90/replay.out"; r=$?
grep -v '^ok' "$S/joint/w90/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w90/replay.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/start framework-20261223/closure/four framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w90/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in start four; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
grep -c "treats all pairs alike" "$W/SHARED.md" "$W/related/ELLIS-short.md" "$S/list/SHORT.md" "$S/joint/start/README.md"
