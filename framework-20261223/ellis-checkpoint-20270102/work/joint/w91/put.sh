#!/bin/bash
# run 91: report folder, notes in runs 89 and 90, shared ledger, short list, replay, commit on my own branch, push, compare the trees
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
grep -q "two readers, and both" w91/orders.mjs || perl -0pi w91/fix3.pl w91/orders.mjs first/atlas.src.html first/README.md || exit 1
bash w91/build.sh || exit 1
grep "two readers" first/orders.log
grep -q "Run 91" start/README.md || perl -0pi w91/fix_old.pl start/README.md || exit 1
grep -q "step 378" four/README.md || perl -0pi w91/fix_old.pl four/README.md || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/first/README.md" "$f" || { perl w91/fix_short_77.pl < "$f" > w91/sh.txt && cp w91/sh.txt "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 91" "$W/SHARED.md" || cat w91/shared.txt >> "$W/SHARED.md"
for n in first start four; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w91/sums_$n"; cp "../w91/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/first" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 70 bash replay.sh < /dev/null > "$S/joint/w91/replay.out"; r=$?
cat "$S/joint/w91/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w91/replay.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/first framework-20261223/closure/start framework-20261223/closure/four framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w91/msg.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD)
echo "$H"
for n in first start four; do
  echo "$n local $(git rev-parse "HEAD:framework-20261223/closure/$n") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q ".[]|select(.name==\"$n\").sha")"
done
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
