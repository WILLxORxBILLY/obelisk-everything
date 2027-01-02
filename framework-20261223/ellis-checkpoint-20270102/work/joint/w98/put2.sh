#!/bin/bash
# mends run 98: one ground for the sign; replays, commits on my own branch, pushes, compares the tree
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
fix() { grep -q "$2" "$1" || { perl -0pi w98/fix3.pl "$1" || exit 1; echo "mended $(basename "$1")"; }; }
fix corner/README.md sure_has_the_minus; fix "$W/SHARED.md" sure_has_the_minus; fix "$W/related/ELLIS-short.md" "the product of section 4 is what counts"; fix "$S/list/SHORT.md" "the product of section 4 is what counts"
cp w98/Corner.lean w98/Corner.log corner/
cd corner || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w98/sums_corner; cp ../w98/sums_corner SHA256SUMS; cp -r . "$W/closure/corner/"
cd "$W/closure/corner" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null; r=$?; echo "exit $r"; [ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/corner framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -m "[skip ci] Run 98 mended: the minus of time is the minus of what is made; the sure corner stands for the kept i, not for the 1 (Ellis session)" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU"
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD); echo "$H remote $(git ls-remote origin claude/ellis-least-gap-20270101 | cut -f1)"
echo "corner $(git rev-parse HEAD:framework-20261223/closure/corner) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="corner").sha')"
git status --short | wc -l; git -C /home/user/obelisk-everything status --short | wc -l
