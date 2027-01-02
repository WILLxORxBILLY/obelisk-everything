#!/bin/bash
# the outside check of the law: longer waves for the steeper metric, report, replay, push
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/w88" || exit 1
grep -q "const qq" beat.mjs || perl -0pi -e 's/const x = at\(\.08\), y = at\(\.04\)/const qq = K > 1 ? .04 : .08, x = at(qq), y = at(qq \/ 2)/ or die 1' beat.mjs || exit 1
timeout 50 node beat.mjs tilt | tee tilt.log
[ "$(grep -c 'under 0.02' tilt.log)" = 10 ] || { echo "not all ten agree"; exit 1; }
cd "$S/joint/time" || exit 1
grep -q "2612.04408" README.md || perl -0pi ../w88/fix_time2.pl README.md || exit 1
grep -q "tilt" replay.sh || perl -0pi -e 's/\(node beat\.mjs five > "\$T\/five\.log"; /(node beat.mjs five > "\$T\/five.log"; node beat.mjs tilt > "\$T\/tilt.log"; / or die 1; s/for f in exact signs speed five; do/for f in exact signs speed five tilt; do/ or die 2' replay.sh || exit 1
cp ../w88/beat.mjs ../w88/tilt.log .
grep -q "2612.04408" "$W/SHARED.md" || perl -0pi -e 's/(whose two first-order laws on the same grid are a slice of the ten of run 87\.)/$1 Their companion, arXiv 2612.04408, gives the two wave speeds for a tilted metric; the law of run 87 gives the same ones (`tilt.log`, two metrics, five directions)./ or die 1' "$W/SHARED.md" || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w88/sums_time; cp ../w88/sums_time SHA256SUMS
cp -r . "$W/closure/time/"
cd "$W/closure/time" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 90 bash replay.sh < /dev/null > "$S/joint/w88/replay.out"; r=$?
grep -v '^ok' "$S/joint/w88/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w88/replay.out")"
[ "$r" = 0 ] || exit 1
printf '%s\n' "[skip ci] Run 88: the law of run 87 gives the wave speeds that arXiv 2612.04408 has for a tilted metric (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > "$S/joint/w88/msg4.txt"
sed 's#-F ../w88/msg.txt#-F ../w88/msg4.txt#' "$S/joint/w88/push.sh" > "$S/joint/w88/push4.sh"
bash "$S/joint/w88/push4.sh"
