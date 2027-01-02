#!/bin/bash
# mends run 101 with the lead of the Lincoln session, replays, commits on my own branch, pushes, compares
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
fix() { grep -q "$2" "$1" || { perl -0pi w101/fix.pl "$1" || exit 1; echo "mended $(basename "$1")"; }; }
fix nearby/README.md "How often are things read"; fix "$W/SHARED.md" "A rate from the register"
cd nearby || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w101/sums_nearby; cp ../w101/sums_nearby SHA256SUMS; cp -r . "$W/closure/nearby/"
cd "$W/closure/nearby" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 80 bash replay.sh < /dev/null; r=$?; echo "exit $r"; [ "$r" = 0 ] || exit 1
cd "$S/joint/wt" || exit 1
git add framework-20261223/closure/nearby framework-20261223/SHARED.md framework-20261223/related/ELLIS-short.md
git commit -q -m "[skip ci] Run 101: how often things are read, a lead from the Lincoln session (Ellis session)" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU"
git push -q origin HEAD:claude/ellis-least-gap-20270101 2>&1 | grep -v "^remote"
H=$(git rev-parse HEAD); echo "$H remote $(git ls-remote origin claude/ellis-least-gap-20270101 | cut -f1)"
echo "nearby $(git rev-parse HEAD:framework-20261223/closure/nearby) remote $(gh api "repos/willxorxbilly/obelisk-everything/contents/framework-20261223/closure?ref=$H" -q '.[]|select(.name=="nearby").sha')"
git status --short | wc -l; git -C /home/user/obelisk-everything status --short | wc -l
