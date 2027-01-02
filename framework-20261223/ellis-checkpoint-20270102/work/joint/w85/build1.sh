#!/bin/bash
# brings the files of run 85 into the report folder, runs the native file, builds the page and the plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/place" || exit 1
mkdir -p "$S/joint/w85/shots"
cp ../w85/Place.lean Place.lean
cp ../w85/place2.lean rows.lean
cat ../w85/lay1.log ../w85/lay2.log ../w85/lay3.log > layers.log
cat ../w85/room1.log ../w85/room2.log ../w85/room3.log > room.log
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f place_obl.awk > G12.obl
"$OBL" run G12.obl 2> ../w85/obl.err | grep -o '"all_satisfied": *[a-z]*'
head -3 ../w85/obl.err
for k in 1 2 3 4 5; do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G12.obl > ../w85/flip.obl
  "$OBL" run ../w85/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w85/shots"
sed 's/PLATE-15-reader/PLATE-16-place/; s/height:425/height:436/' ../w84/plates.mjs > ../w85/plates.mjs
node ../w85/plates.mjs "$PWD" "$S/joint/w85/shots"
ls "$S/joint/w85/shots"
