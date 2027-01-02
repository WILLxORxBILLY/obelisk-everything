#!/bin/bash
# run 88, fourth part: proofs without idle steps, report, shared ledger, replay, push
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
sed -i '/all_goals (try split_ifs) <;> linarith/d' Room.lean
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH; (timeout 60 lean Room.lean < /dev/null; echo "exit $?") > RoomLean.log 2>&1)
cat RoomLean.log
[ "$(tail -1 RoomLean.log)" = "exit 0" ] && ! grep -q "sorry\|warning" RoomLean.log || exit 1
cd "$S/joint/time" || exit 1
grep -q "Room.lean" README.md || perl -0pi ../w88/fix_time4.pl README.md || exit 1
grep -q "Room" replay.sh || perl -0pi -e 's/Carried\.lean Shares\.lean/Carried.lean Shares.lean Room.lean/ or die 1; s/for f in Time Carried Shares; do \(/for f in Time Carried Shares Room; do (/ or die 2; s/for f in Time Carried Shares; do \[/for f in Time Carried Shares Room; do [/ or die 3; s/node readers\.mjs > "\$T\/readers\.log"\) &/node readers.mjs > "\$T\/readers.log"; node row.mjs > "\$T\/row.log") &/ or die 4; s/(same "\$T\/readers\.log" readers\.log "readers\.log: readers as shares")/$1; same "\$T\/row.log" row.log "row.log: layers made by themselves"/ or die 5' replay.sh || exit 1
cp ../w88/Room.lean .; cp ../w88/RoomLean.log Room.log; cp ../w88/room.mjs row.mjs; cp ../w88/roomrow.log row.log
grep -q "while_there_is_room" "$W/SHARED.md" || perl -0pi ../w88/fix_shared4.pl "$W/SHARED.md" || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w88/sums_time; cp ../w88/sums_time SHA256SUMS
cp -r . "$W/closure/time/"
cd "$W/closure/time" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 85 bash replay.sh < /dev/null > "$S/joint/w88/replay.out"; r=$?
grep -v '^ok' "$S/joint/w88/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w88/replay.out")"
[ "$r" = 0 ] || exit 1
printf '%s\n' "[skip ci] Run 88, fourth part: while the past is small beside the start, all depths together make news at most e^2 times as large (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > "$S/joint/w88/msg7.txt"
sed 's#-F ../w88/msg.txt#-F ../w88/msg7.txt#' "$S/joint/w88/push.sh" > "$S/joint/w88/push7.sh"
bash "$S/joint/w88/push7.sh"
