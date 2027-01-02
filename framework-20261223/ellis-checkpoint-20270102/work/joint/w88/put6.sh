#!/bin/bash
# run 88, third part: report, shared ledger, short list, replay, push
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/w88" || exit 1
sed -i 's/`shares\.log`/`readers.log`/g; s/`shares\.mjs`/`readers.mjs`/g' block.md fix_time3.pl fix_shared3.pl
cd "$S/joint/time" || exit 1
grep -q "Shares.lean" README.md || perl -0pi ../w88/fix_time3.pl README.md || exit 1
grep -q "Shares" replay.sh || perl -0pi -e 's/cp kinds\.lean Time\.lean Carried\.lean/cp kinds.lean Time.lean Carried.lean Shares.lean/ or die 1; s/for f in Time Carried; do \(/for f in Time Carried Shares; do (/ or die 2; s/for f in Time Carried; do \[/for f in Time Carried Shares; do [/ or die 3; s/node full\.mjs > "\$T\/full\.log"\) &/node full.mjs > "\$T\/full.log"; node readers.mjs > "\$T\/readers.log") &/ or die 4; s/(same "\$T\/full\.log" full\.log "full\.log: things and meanings")/$1; same "\$T\/readers.log" readers.log "readers.log: readers as shares"/ or die 5' replay.sh || exit 1
cp ../w88/Shares.lean ../w88/Shares.log .
cp ../w88/shares.mjs readers.mjs; cp ../w88/shares.log readers.log
grep -q "Shares.lean" "$W/SHARED.md" || perl -0pi ../w88/fix_shared3.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "never by a factor" "$f" || perl -0pi -e 's/From a finite start this holds though things are made without end, once nothing new is meant\. If so news stays small/And while things are made without end, news on links grows at most like a line, never by a factor. If so news stays small/ or die 1; s/Not forced: which way time points,/There is room only while the register is far from full: when all is made that can be meant, the readers forget all distance. Not forced: which way time points,/ or die 2' "$f" || exit 1
done
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w88/sums_time; cp ../w88/sums_time SHA256SUMS
cp -r . "$W/closure/time/"
cd "$W/closure/time" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 100 bash replay.sh < /dev/null > "$S/joint/w88/replay.out"; r=$?
grep -v '^ok' "$S/joint/w88/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w88/replay.out")"
[ "$r" = 0 ] || exit 1
printf '%s\n' "[skip ci] Run 88, third part: readers as shares; news never grows by a factor, for any start; even readers forget distance, so a full register has no room (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > "$S/joint/w88/msg6.txt"
sed 's#-F ../w88/msg.txt#-F ../w88/msg6.txt#' "$S/joint/w88/push.sh" > "$S/joint/w88/push6.sh"
bash "$S/joint/w88/push6.sh"
