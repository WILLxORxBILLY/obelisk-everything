#!/bin/bash
# brings run 87 into the report folder, makes the logs in parts side by side, runs the native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w87" || exit 1
mkdir -p shots
ulimit -s unlimited
(for d in 2 3 4 5; do ./laws4.bin plain $d; done) > plain.log &
(for d in 2 3 4 5; do ./laws4.bin wave $d; done; ./laws4.bin sum) > ws.log &
(./laws4.bin uneven 3 3 1; ./laws4.bin uneven 3 3 101; ./laws4.bin uneven 4 3 1; ./laws4.bin uneven 4 3 2; ./laws4.bin uneven 4 4 3; ./laws4.bin uneven 4 3 101) > uneven.log &
(for d in 2 3 4 5; do ./laws4.bin own $d; done) > own.log &
wait
(./laws4.bin change 3; ./laws4.bin change 4) > change.log
cd "$S/joint/forced" || exit 1
cp ../w87/laws4.lean laws.lean; cp ../w87/Forced.lean ../w87/Forced.log ../w87/angles.mjs ../w87/angles.log ../w87/plain.log ../w87/uneven.log ../w87/own.log ../w87/change.log .
grep "long waves" ../w87/ws.log > wave.log; grep -v "long waves" ../w87/ws.log > sum.log
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f forced_obl.awk > G14.obl
"$OBL" run G14.obl 2> ../w87/obl.err | grep -o '"all_satisfied": *[a-z]*'
head -3 ../w87/obl.err
for k in 1 2 3 4 5; do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G14.obl > ../w87/flip.obl
  "$OBL" run ../w87/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w87/shots"
sed 's/PLATE-17-grain/PLATE-18-forced/; s/height:436/height:430/; s/width:760/width:780/' ../w86/plates.mjs > ../w87/plates.mjs
node ../w87/plates.mjs "$PWD" "$S/joint/w87/shots"
cat change.log uneven.log | cut -c1-260
