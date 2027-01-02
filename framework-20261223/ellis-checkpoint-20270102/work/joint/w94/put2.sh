#!/bin/bash
# the addition to run 94: texts, sums, replay, commit on my own branch, push, compare the tree
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
grep -q "nothing_is_written\`, added" answer/README.md || perl -0pi w94/add5.pl answer/README.md || exit 1
grep -q "Write.nothing_is_written" "$W/SHARED.md" || perl -0pi w94/add4.pl "$W/SHARED.md" || exit 1
grep -q "odds other than none" "$W/SHARED.md" || perl -0pi w94/add5.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do grep -q "written down there at all" "$f" || perl -0pi w94/add5.pl "$f" || exit 1; done
cd answer || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w94/sums_answer; cp ../w94/sums_answer SHA256SUMS
cp -r . "$W/closure/answer/"
cd "$W/closure/answer" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null > "$S/joint/w94/replay2.out"; r=$?
cat "$S/joint/w94/replay2.out"; echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w94/replay2.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/answer framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -F ../w94/msg2.txt
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD); echo "$H"
echo "answer local $(git rev-parse "HEAD:framework-20261223/closure/answer") remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="answer").sha')"
git status --short | wc -l
git -C /home/user/obelisk-everything status --short | wc -l
