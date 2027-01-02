#!/bin/bash
# while there is room: proofs and a count, side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Room.lean < /dev/null; echo "exit $?") > RoomLean.log 2>&1) &
timeout 60 node room.mjs > roomrow.log 2>&1 &
wait
cut -c1-900 RoomLean.log | head -90
cat roomrow.log
