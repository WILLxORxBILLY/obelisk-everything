#!/bin/bash
# brings run 102 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/staynear" || exit 1
mkdir -p ../w102/shots
cp ../w102/Stay.lean ../w102/Stay.log ../w102/world.mjs ../w102/stay.mjs ../w102/ties.mjs ../w102/bodies.mjs .
for f in stay ties bodies; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f stay_obl.awk > G30.obl
"$OBL" run G30.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G30.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G30.obl > ../w102/flip.obl
  "$OBL" run ../w102/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w102/shots"
sed 's/PLATE-18-forced/PLATE-33-stay/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w102/plates.mjs
node ../w102/plates.mjs "$PWD" "$S/joint/w102/shots"
ls ../w102/shots; head -3 ties.log | cut -c1-330
