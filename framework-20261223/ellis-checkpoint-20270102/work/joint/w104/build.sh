#!/bin/bash
# brings run 104 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/room" || exit 1
mkdir -p ../w104/shots
cp ../w104/Room.lean ../w104/Room.log ../w104/room.mjs .
for f in room; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f room_obl.awk > G32.obl
"$OBL" run G32.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G32.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G32.obl > ../w104/flip.obl
  "$OBL" run ../w104/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w104/shots"
sed 's/PLATE-18-forced/PLATE-35-room/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w104/plates.mjs
node ../w104/plates.mjs "$PWD" "$S/joint/w104/shots"
ls ../w104/shots; cat room.log | cut -c1-330
