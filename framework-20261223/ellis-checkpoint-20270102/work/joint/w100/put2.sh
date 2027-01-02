#!/bin/bash
# mends run 100 after the Finster session's attack, replays, commits on my own branch, pushes, compares
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
fix() { grep -q "$2" "$1" || { perl -0pi w100/fix2.pl "$1" || exit 1; echo "mended $(basename "$1")"; }; }
fix rest/README.md "cleaning lemma"; fix "$W/SHARED.md" "the cleaning lemma (Finster)"; fix "$W/related/ELLIS-short.md" "With three cells it can fail"; fix "$S/list/SHORT.md" "With three cells it can fail"
cd rest || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w100/sums_rest; cp ../w100/sums_rest SHA256SUMS; cp -r . "$W/closure/rest/"
cd "$W/closure/rest" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null; r=$?; echo "exit $r"; [ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/rest framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -m "[skip ci] Run 100 mended after the Finster session's attack: one naming holds for two cells, not for three; seven near ones in a flat net; the cleaning lemma named (Ellis session)" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU"
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD); echo "$H remote $(git ls-remote origin claude/ellis-least-gap-20270101 | cut -f1)"
echo "rest $(git rev-parse HEAD:framework-20261223/closure/rest) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="rest").sha')"
git status --short | wc -l; git -C /home/user/obelisk-everything status --short | wc -l
